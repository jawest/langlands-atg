# Coupled-center ghosts and exact cuspidal multiplicities for diagonal μ₃ quotients

**Paper-level theorem, 30 December 2026.** The ghost obstruction of [Theorem B2](REVERSE-TYPE-A-CLOSURE.md#4-theorem-b-fibres-over-gl-twist-classes-and-the-ghost-obstruction-u) is genuinely nonzero for actual global cusps; it is not merely an abstract finite group obstruction. A single classical Heisenberg pair produces a family with exactly calculable multiplicities on split semisimple groups. No gln input or Lean verification is used.

## 1. Classical arithmetic input

Let F be any number field. Take a Heisenberg extension L/F of degree 27, unramified at primes above 3, as in [Anandavardhanan–Matringe §9.2, Proposition 9.3 and Remark 16](https://arxiv.org/pdf/2010.05678#page=29), following Blasius. Let P₀ and P₁ be the actual degree-three cuspidal GL₃ automorphic inductions of the two nontrivial central characters of the finite Heisenberg group. The source proves that they are character twists locally at every place, but not by a single global Hecke character. Their central characters are trivial: in the Schrödinger model the translation generator is a 3-cycle, the diagonal generator has eigenvalues 1, ζ₃, ζ₃², and the central generator is scalar ζ₃; each determinant is one. The dual central character gives the same determinants. Their finite-image GL₃ parameters are L-algebraic.

Choose local characters μ_v with P₁,v ≅ P₀,v ⊗ (μ_v ∘ det). The determinant-one condition forces μ_v³ = 1. They can be taken unramified almost everywhere, because the cusps are both unramified there and local GL LLC identifies a twisting character on inertia. The local self-twist groups X_v for P₀,v and P₁,v coincide; every member is cubic. No Hecke character λ can have λ_v ∈ μ_v X_v for every v: otherwise strong multiplicity one for GL₃ gives P₀ ⊗ (λ ∘ det) ≅ P₁. Nor can λ_v ∈ μ_v² X_v for every v, since λ² would contradict the former assertion. For any actual GL₃ cusp Q with everywhere locally twist-equivalent components to P₀, the only possible global twist classes are [P₀] and [P₁]. Indeed, the fixed-rational-datum generic constituent of the restriction to SL₃ is the same at every place, and by Theorem A the resulting cuspidal copy occurs in Q's restriction. Proposition 9.3 classifies exactly these SL₃ packets.

## 2. The diagonal quotient

For r ≥ 1 set H_r=(SL₃^r)/diag μ₃, with diagonal center embedded in all r factors. Then M=GL₃^r; the ambient J of the general multiplicity theorem is the quotient of SL₃^r × G_m^r by ((ξ,…,ξ),(ξ⁻¹,…,ξ⁻¹)) for ξ∈μ₃. Consequently Q₁=G_m^r/diag μ₃. Use rational split-torus coordinates x_i=z_i/z_r for i<r, y=z_r³. The map p_M to R=G_m^r is
```
p_M(x_1,…,x_{r-1},y)=(x_1³ y,…,x_{r-1}³ y,y).
```
This follows directly from determinants of the scalar multiples z_i g_i. The diagonal line x_i=1 is an F-defined copy of G_m and its image in R is (y,…,y).

For a vector a∈{0,1}^r let Π_a=(⊠_i P_{a_i})⊠1 on M×Q₁. Its central restriction to the embedded R is trivial, so its fixed-rational-datum generic restriction produces an actual cusp σ_a of H_r. Fix the same rational generic datum for every a.

**Theorem.** For a,b∈{0,1}^r the representations σ_a and σ_b are isomorphic if and only if |a|≡|b| (mod 3), where |a| is the number of entries equal to 1. Moreover the *total* cuspidal multiplicity of σ_a is
```
m(σ_a)=Σ_{0≤j≤r, j≡|a| mod 3} binom(r,j).
```
Hence for r=2 multiplicities by residues 0,1,2 are respectively 1,2,1. The three residue classes are present for r≥2. For r≥1 the displayed formula applies to every present residue.

*Proof.* The local twist from the GL tuple a to b is (μ_v^{b_i-a_i})_i. Along p_M its pullback is μ_v^{|b|-|a|}(y) since μ_v³=1. A local tuple of self-twists pulls back through p_M to X_v on the same y-line, because each self-twist has order dividing 3 and the product of r copies of X_v is X_v. For the two actual tuples with Q₁-component 1, their local ambient restrictions agree at all v if |b|−|a| is divisible by 3; the fixed rational generic constituents are then identical. Conversely even allowing arbitrary Hecke Q₁-components over the tuple b, the criterion B2 requires a global character Ξ whose restriction to x_i=1 has local components in μ_v^{|b|-|a|} X_v. For a nonzero residue this contradicts §1. Thus not only σ_a≄σ_b for different residues: *no* choice of the global Q₁-component over the competing tuple can contribute to σ_a. For equal residues Π_b already contributes, with trivial Q₁-component.

Every contributing ambient cusp class has GL coordinates locally twist-equivalent to the respective P_{a_i}, and by §1 its tuple must be represented by one of the binary vectors b. Over such a tuple, B1 gives trivial fixed-tuple ambiguity. Indeed any compatible global character of Q₁ is locally of the form λ_v(y), λ_v∈X_v. It is therefore globally pulled back from a Hecke character λ which is a global self-twist of P₀ by strong multiplicity one. The same λ self-twists P₁ (local comparison followed by strong multiplicity one), and using λ in one GL factor pulls it back to exactly λ(y) in p_M^*X_glob, with inverse if needed. Thus the quotient A^aut/X^aut is trivial. Theorem A3 counts one embedded cuspidal copy per admissible tuple, which gives the asserted binomial sum. QED.

As a direct numerical control, the root-of-unity filter expresses that sum as (2^r + 2 cos((r−2s)π/3))/3 for residue s. It sums to 2^r across the three residues, as expected. No general enhanced arithmetic packet identification follows from this result; it treats actual generic cusps on this coupled split type-A family.

## 3. Smallest displayed coupled example

For r=2, starting from (P₀,P₀), the tuple (P₁,P₀) is locally twist-equivalent in both coordinates but fails the global Q₁-character extension test. The same holds for (P₁,P₁). In contrast (P₁,P₀) and (P₀,P₁) give the *same* actual H₂ cusp because their opposite cubic twists cancel identically after pullback along p_M. Its two distinct ambient classes give exact multiplicity two. This is a counterexample to dropping the global character-extension condition from the general assembly theorem, and a positive control for cancellation in a coupled center.

The Heisenberg cusp inputs and their SL₃ multiplicities are classical (Blasius); the argument here applies them to a diagonal central quotient and counts the resulting embedded copies. No priority assertion is made.
