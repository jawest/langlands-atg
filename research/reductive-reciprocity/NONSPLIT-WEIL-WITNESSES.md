# From a nonsplit Weil witness to infinitely many good primes

**Research draft.** This extends [the local extraction argument, §2](https://github.com/jawest/langlands-atg/blob/531ed7c64da75d63033d9aa4ed2851c4c1063b02/research/reductive-reciprocity/DISTINCT-FOURTHS.md). The reason it works is that we need to split neither the whole local parameter nor even the matrix furnishing the witness. We need the trace to be constant on **one commutator coset** after a suitable base change. An index-two induction has trace zero on the entire swapping coset, just where passing to its inducing field would lose the witness.

## Statement

Over a number field $L$ take three unitary cuspidal $\mathrm{GL}_2$ representations $\pi_i$ and a cubic Hecke character $\eta$. Use the unitary isobaric lifts $A_i=\mathrm{Ad}\,\pi_i$ and $B_i=\mathrm{Sym}^4\pi_i\otimes\omega_i^{-2}$, allowing weak matching. Neither distinctness of the fourths nor a joint distribution is needed. At a finite place $w$ let $\rho_i$ denote the underlying Frobenius-semisimple two-dimensional Weil representations, forgetting monodromy, and put
$$
 x_i(h)=(\mathrm{tr}\,\rho_i(h))^2/\det(\rho_i(h))-1.
$$
Here the numerator is the **square of the trace**. Suppose for a single $h\in W_{L_w}$ that $\eta_w(h)\ne1$ and the three $x_i(h)$ are pairwise distinct. Assume for each $i$ one of the following:

* $\rho_i$ is split or induced from a quadratic extension;
* its projective image is tetrahedral;
* its projective image is octahedral and the projection of **this $h$** is even in $S_4$.

Then at infinitely many good primes $v$ with $\eta(v)\ne1$ the three adjoint traces are pairwise distinct. This is infinitude in the union of the two nonidentity classes, not a density assertion. In the aligned cubic orbit of the linked note it forces infinitely many failures of the rank-nine test. It does not produce a witness for an arbitrary fixed triple.

## What the functional equations see

Write
$$
 V=(1-\eta)\sum_{i\bmod 3}(A_i\otimes B_{i+1}-A_{i+1}\otimes B_i).
$$
Assume only finitely many good separations. At almost every prime the virtual unramified parameter $V$ vanishes: a repeated adjoint trace means equal ratios up to inversion, so the same pair repeats at all powers. If the filter is zero it stays zero at all powers. Thus $V$ remains zero almost everywhere up **any** finite tower of prime cyclic base changes, by powering the good Frobenius classes. The three forms upstairs need no longer be conjugate, or even cuspidal. Base change each summand, not a conjectural tensor transfer.

At every level the local extraction lemma of the linked §2 gives zero signed multiplicity for each character in the underlying local $V$. To recall the mechanism: twist the global pair functional equations by a character with prescribed unit restriction here and enough ramification at the other bad finite places. Divisors from the chosen local factors recur vertically, while archimedean divisors lie on finitely many horizontal lines. Thus the chosen rational gamma quotient has no divisor in $\mathbf C^\times$. On inertia invariants the two ends of each monodromy string give the same divisor as the whole underlying string by telescoping. Zero divisor says the signed eigenvalue multiplicities are constant along each $q^\mathbf Z$-orbit, hence zero by finite support. Varying the unit restriction detects the character summands.

Any required tower of local quadratic and cyclic cubic extensions can be realized one step at a time at the chosen place by [Grunwald–Wang, Theorem 2.3](https://arxiv.org/pdf/1401.0389#page=7) (no special case in these degrees). We use [Arthur–Clozel, Chapter III](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=215) for prime cyclic base change and [compatibility with restriction under local Langlands](https://numdam.org/item/AST_2005__298__17_0.pdf#page=68). This use of **strong** base change is distinct from the weak symmetric-power input. All statements about restrictions below concern underlying Weil representations only.

## Checking the two weak lifts locally

Here are details so no assertion of strong symmetric-fourth compatibility at a wild prime is needed. At every level compare the following formal identities, writing the local symbols also for the good-place data:
$$
 \rho_i\otimes\rho_i^\vee=1+A_i,\qquad
 A_i\otimes A_i=1+A_i+B_i.
$$
These are initially good-place identities. Extraction gives the character part of the first identity everywhere, and of the second with the actual local $A_i$. Once $\rho_i$ is split this exhausts first rank three, then rank five. The expected traces are $x_i$ and $x_i^2-x_i-1$.

For an index-two induction restrict to the inducing subgroup, where the calculation is split. A semisimple representation with this restriction is determined by the restriction and its character summands downstairs: the nonfixed characters occur in pairs and have a unique induced irreducible, while each invariant character extends over a cyclic quotient and contributes only lines. Apply this first to $A_i$, then to $B_i$ using the second comparison. This also handles projective Klein four by choosing an index-two cyclic subgroup of the projective image.

For projective $A_4$ first restrict to the inverse image of the normal Klein four. The preceding argument applies there. The two lifts therefore factor through $A_4$ downstairs, since the projective kernel already acts trivially upstairs. The three nontrivial Klein characters form one free orbit for the quotient $C_3$, hence yield only the induced three-dimensional irreducible. The rest are lines. Again the two comparisons in order determine both lifts. In the octahedral case of the statement we will only need this **after** passing to the index-two tetrahedral subgroup.

## Keep the witness, discard the variation

Starting with $W=W_{L_w}$, make the following restrictions, always retaining $h$.

1. Cut every octahedral projection down to $A_4$ by its sign kernel.
2. For a tetrahedral projection with $h$ in the Klein four, cut to that subgroup by the cyclic cubic quotient. A finite cyclic projective image is split, by diagonalizing a lift of a generator. A remaining tetrahedral projection with $h$ outside the Klein four has adjoint trace zero on the whole $h[W,W]$ coset: every element there projects to a three-cycle.
3. Whenever a quadratic induction has $h$ in its inducing subgroup, restrict there. Otherwise its trace is zero on the swapping coset and its **adjoint** trace is $-1$ there. A split parameter has adjoint trace determined by two characters.

At each step use the current subgroup or intersect it with the preselected kernel, skipping trivial steps. Previously obtained constancy persists because the commutator subgroup only shrinks. This gives a local tower as above. Denote the final Weil group by $H$ and its closed commutator subgroup by $C$. The image of $C$ on all the parameters is finite: it lies in the inertia image. Averaging on that finite image projects onto the character summands, since the remaining quotient is abelian and the representations semisimple. Consequently
$$
 0=\int_C\mathrm{tr}\,V(hc)\,dc
   =(1-\eta_w(h))\prod_{i<j}(x_j(h)-x_i(h)).
$$
The first equality is extraction, the second is constancy and the Vandermonde determinant. This contradicts the witness.

## Why not just say “solvable”?

There is an exact finite-group limit to this proof. Let $H_0=S_4\times_{S_3}S_4$ using the quotient by the Klein four, and take the two rotation characters and the constant $3$. On even pairs both permutations either project to a three-cycle or lie in the Klein four, so the determinant is zero. On odd pairs it takes values $0,16,-16$ with counts $24,12,12$. The interchange of the two factors reverses the determinant but fixes every abelian character: indeed the commutator contains both Klein factors by commutation with the diagonal $S_4$, leaving just the sign as abelianization.

The cancellation survives **every subnormal restriction**. A subnormal subgroup containing a separating pair projects onto both $S_4$'s, since each projection contains an odd element and no proper normal subgroup of $S_4$ does. Its kernel in either factor is normal in that factor and contained in the Klein four, hence trivial or the whole Klein four. The graph case cannot separate: an isomorphism preserves order, while the two odd entries must have orders two and four. Thus the subgroup is the entire fibre product. For an independent cubic filter take $H_0\times C_3$; a subgroup projecting onto $H_0$ and onto $C_3$ is the full product since $H_0$ has no cubic quotient. The same cancellation follows.

This is a limit on deductions from character multiplicities in abstract towers, **not** a claim of local realizability or a global counterexample. In particular, base changing all the way to a splitting field can erase precisely the element being tested.

<details><summary>Reproduce the finite count (Python 3, standard library)</summary>

~~~python
from itertools import permutations,product
from collections import Counter
P=list(permutations(range(4)))
I=P[0]
def mul(a,b): return tuple(a[i] for i in b)
def inv(a): return tuple(a.index(i) for i in I)
def odd(a): return sum(a[i]>a[j] for i in I for j in I if i<j)%2
def tr(a): return (-1)**odd(a)*(sum(i==a[i] for i in I)-1)
V=[a for a in P if not odd(a) and mul(a,a)==I]
H=[(a,b) for a,b in product(P,repeat=2) if mul(inv(a),b) in V]
c=Counter(); s=Counter()
for a,b in H:
 x,y=tr(a),tr(b)
 d=(y-x)*(3-x)*(3-y)
 c[odd(a),d]+=1
 s[odd(a)]+=d
assert len(H)==96 and all(v==0 for v in s.values())
print(c,s)
for a in P:
 if not odd(a):continue
 # odd x plus all conjugates generate S4: normal closure
 S={mul(mul(inv(g),a),g) for g in P}
 while len(T:= S|{mul(g,h) for g,h in product(S,repeat=2)})>len(S): S=T
 assert len(S)==24
print('odd normal closures OK')
~~~

</details>
