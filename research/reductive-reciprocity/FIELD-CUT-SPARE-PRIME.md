# One spare prime removes the exponent-two restriction for unitary lines

**Claim for review.** The globalization argument in [Wild determinant twists, §2](FIELD-CUT-WILD-LOCAL-REFEREE.md) works for the **entire 2-primary subgroup** of determinant self-twists, of arbitrary exponent. Consequently, on the same tempered local correspondence and quasi-split generic multiplicity inputs, restriction from $U(V)$ to $SU(V)$ is multiplicity-free for *all* tempered parameters that are sums of good-parity characters, with repetitions allowed. This concerns Hermitian spaces over quadratic extensions of nonarchimedean local fields of characteristic zero. The assertion about the local commutator is conditional on the cited representation-theoretic inputs; the auxiliary arithmetic lemma below is independent.

The obstruction to copying the elementary-abelian proof is real. Extending a prescribed character by taking uncontrolled roots need not preserve its order. Requiring the extension to have the original order can encounter a Wang obstruction. But the globalization field is **ours to choose**. A spare prime of residue size three can detect the entire possible obstruction.

## The arithmetic lemma

Let $D/k$ be a quadratic extension of dyadic local fields. Choose a totally real $F$ with one completion $F_v=k$ and a degree-one place $r$ over 3. Indeed approximate a primitive polynomial for $k/\mathbf Q_2$ by a rational monic polynomial of the same degree, keeping all roots real and distinct at infinity and splitting into distinct linear factors over $\mathbf Q_3$. Use weak approximation on the coefficients, Krasner and stability of simple roots. Irreducibility at 2 ensures global irreducibility. Choose a CM extension $E/F$ with completion $D$ at $v$ and ramified at $r$ by prescribing a totally negative radicand in the two required local square classes. Choose a further unramified inert finite place $w$ away from both. Write $T=U_{E/F}(1)$, $C=T(F)\backslash T(\mathbf A_F)$ and $T_j=T(F_j)$.

For every $m=2^a$, $a\ge1$, the natural map
$$
                 T_v/T_v^m \ \times\ T_w/T_w^m
                    \longrightarrow C/C^m
$$
is injective. More generally one may use any finite list of places avoiding $r$.

**Proof.** For $t\in T(F)$ locally an $m$th power off that list, take its Kummer cocycle in $T[m]$. In one geometric coordinate this cyclic group has Galois action by the cyclotomic character multiplied by the quadratic character of $E/F$. Write $P$ for its action image. The cocycle may be computed on a finite Galois quotient carrying both it and the action. It vanishes on the kernel of the action: for any element of the kernel choose, by Chebotarev away from the list, an unramified Frobenius in its conjugacy class. A local root makes its cocycle a coboundary on the cyclic group, hence zero on that element because the action is trivial. Conjugation preserves this vanishing. Thus the cocycle descends to $P$.

At $r$ the cyclotomic action is unramified. Quadratic inertia gives $-1$ and an arithmetic Frobenius gives $3$ up to sign. These generate the **full** unit group modulo $2^a$: for $a\ge3$ the element $-3$ generates the units $1\bmod4$ by $v_2((-3)^{2^j}-1)=j+2$, and the two smaller cases are immediate. In particular the decomposition group maps onto $P$. The single local root at $r$ now provides a coboundary on all of $P$. Hence $t$ is a global torus power.

A tuple trivial in $C/C^m$ is a rational $t$ times an adelic power, so $t$ has just the local property proved above. Dividing by a rational root proves the injection. This argument is stronger than vanishing of the everywhere-local defect: the allowed list need not pass a power test in advance. It is essential that the spare place be outside it.

**Character consequence.** Given a finite abelian 2-group $P_0$ of local characters at $v$, decompose into cyclic factors and extend a generator of order $m$ using the displayed injection, prescribing triviality at $w$. The quotient $C/C^m$ is compact Hausdorff since the torus is anisotropic; the prescribed subgroup is finite. Compact abelian character extension gives a character of order dividing $m$, and restriction forces equality. Extending the cyclic factors separately gives a group of automorphic characters isomorphic by restriction to $P_0$. We impose no condition at $r$. At infinity they are trivial by connectedness. The construction needs no regularity of the auxiliary global parameter.

## Application to the commutator

Keep the notation and the actual representation stabilizer $X$ of the linked report. The local duality argument there forces the commutator pairing to take values in $\{\pm1\}$. It suffices to treat the Sylow 2-subgroup $P_0$. Away from dyadic residue characteristic it is cyclic because the norm-one group has a pro-odd open subgroup with cyclic quotient (reduction in the quadratic field). At dyadic places suppose $P_0$ is nontrivial.

The local action on the **lines** is free since twisting multiplies by a character pulled back along a surjection. The multiplicities and enhancement bits are constant on every orbit since these twists preserve the representation, not just its parameter. Thus the scalar test is positive: all orbits have even size. The space is quasi-split and the dimension even. Use the preceding arithmetic lemma for this $P_0$.

As in [the simultaneous globalization proof](FIELD-CUT-WILD-LOCAL-REFEREE.md#2-the-order-four-test-by-simultaneous-globalization), take one global representative per copy of each local orbit, of the correct conjugate-dual sign. Prescribe distinct local representatives at $w$ and translate by the extended $P_0$. This is possible by ordinary character extension on the compact product at $v,w$ after fixing the common base restriction. No order restriction is needed on these representatives. The translates are distinct by restriction at $v$ within each orbit and at $w$ between representatives. At $w$ an orbit collapses to one line of even multiplicity and can carry the compensating bit of its orbit at $v$. Each global index then has sign product one. Choose the Whittaker member everywhere else, **including at $r$**, with no demand that it be unramified there.

The quasi-split global generic formula gives one copy. The extended twists fix it: at $v$ by definition, at $w$ by triviality, and elsewhere by uniqueness of the Whittaker member since the list is permuted. On that copy their multiplication operators commute. Local intertwiners away from $v,w$ commute by normalization on the Whittaker line, and at $w$ take identities. The global commutator therefore equals the local commutator at $v$. This proves its triviality on $P_0$ and hence on all of $X$. By the finite commutant calculation in §1 of the linked report every restricted constituent occurs once.

No claim is made for general higher-dimensional bare summands on which a nontrivial twist might act internally, for division forms, or for a prescribed globalization field. The auxiliary ramification is precisely why this argument does not contradict the [fixed-field determinant failure](FIELD-CUT-FREE-LIFT-REFEREE.md#a-third-obstruction-every-local-test-passes).
