# A single local test changes the cuspidal multiplicity

**Draft for review.** This refines [the two-distinct-block calculation, §§5–6](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md). Its example with $29b$ gives an obstruction at 29 but does **not** isolate that place: 17 obstructs as well. We give two constructions using the **same quadratic inducing field** and the same determinant. One passes every local test; the other fails **exactly at 3**. This does not say that two distinct GL cusps agree away from 3.

## 1. Test and field

Take $F=\mathbf Q$, $L=F(\sqrt{13})$, $K=L(\sqrt{17})$, and the determinant-norm group of rank four with trivial central character. Put $U=\mathrm{Gal}(K/L)$, let $\eta$ be the quadratic character of $K/L$ and write $\theta$ for the involution of $L/F$. Set
$$
 b=(9+\sqrt{13})/2,\qquad B=321b,\qquad M=L(\sqrt B).
$$
Here $321=3\cdot107$. Let $\delta$ cut out $M/L$. Then $\delta\delta^\theta=\eta$ since $N_{L/F}B=321^2\cdot17$. The same relation holds for the alternative $B=29b$.

Take a unitary Hecke character $\kappa$ of $M$ restricting to $\delta$ on scalar idèles of $L$, and form
$$
 \sigma=\mathrm{AI}_{M/L}\kappa,\qquad \pi=\mathrm{AI}_{L/F}\sigma.
$$
Both determinants are one by the induction sign formula. The free labels below ensure cuspidality, two distinct upper blocks and no vertical self-twist of $\sigma$. We use the [full-knot sector calculation](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) and the linked note's elementary test (8), **not** its analytic pole criterion. At each rational place with decomposition group $U$, the place splits in $L$ and the same nontrivial vertical character $\eta_v^*$ is seen at both places $w$ above it. The second sector survives precisely if at least one of the two local parameters $P_w$ of $\sigma$ is fixed by $\eta_v^*$ there, at every such $v$. Indeed the two sector sums differ by twisting one block and one may twist the entire sum by $\eta_v^*$; cancel the common summand in either comparison. Every member surviving the initial product test then has total multiplicity two if all tests pass, one otherwise.

## 2. The only variable test

At any such $v$ outside $3,107,17$ both local $\delta_w$ are unramified, so one equals $\eta_v^*$ by the product relation. This suffices because local induction has the quadratic self-twist $\delta_w$. The prime 2 is inert in $L$, and infinity splits in $K$. At 17 the unit conjugate of $b$ has residue 9 and $321\equiv15=7^2\bmod17$. Thus one conjugate of $B$ is a local square and the other gives the vertical character.

Both 3 and 107 split in $L$, both are inert in $\mathbf Q(\sqrt{17})$, and both are $3\bmod4$. Over either prime $q$ and at either $w$, the quadratic extension $M_w/L_w$ (writing $M_w$ for the unique completion) is ramified with uniformizer $u=\sqrt B$. Its involution $a$ negates $u$ and acts trivially on the residue field. The target twist $\eta_v^*$ is unramified quadratic. Its norm pullback is again unramified quadratic since the residue degree is one.

Prescribe $\kappa_w$ on units by the quadratic residue character and choose its value on $u$ to square to $\delta_w(B)$. This extends $\delta_w$ since $B$ is a base uniformizer and the ramified quadratic character restricts to the residue character on units. Then
$$
       \kappa_w^a/\kappa_w=1\ \text{on units},\qquad
       (\kappa_w^a/\kappa_w)(u)=\delta_w(-1)=-1 .
$$
Thus $\kappa_w^a/\kappa_w=\eta_v^*\circ N_{M_w/L_w}$ and induction passes the test. Use this prescription over 107 in both constructions.

* **Multiplicity two.** Use the same tame prescription above 3.
* **Multiplicity one.** At **both** places above 3 multiply the tame character by a character trivial on $L_w^\times$ and nontrivial on $(1+u\mathcal O)/(1+u^2\mathcal O)\simeq\mathbf F_3$. Such a character exists: this quotient injects into $M_w^\times/(L_w^\times(1+u^2\mathcal O))$ by the even valuation of base differences, and a character extends on that finite abelian group. The involution acts by negation, so the new conjugate ratio is nontrivial on principal units. It cannot equal the unramified pullback. Nor is that pullback trivial. Restricting the induced parameter back to the quadratic field therefore rules out a self-twist at either place. This is the only failed test.

## 3. Global realization

Use the local induction compatibility of [Henniart, Theorem 5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=8) and the character-prescription argument in §6 of the linked note. For clarity, the auxiliary prime 373 splits in $K$ and $M$: the residues of $b$ are $38,344$, giving $262,16$ for $B$, both nonzero squares. On the four unit groups prescribe inverse pairs of powers $\pm1$ and $\pm2$ of a character of order 372, one pair over each place of $L$. This agrees on diagonal units with $\delta$. The prescribed whole multiplicative groups above 3 and 107 are compact modulo the corresponding base groups. Together with the units at 373 they give a closed product with the scalar idèle classes; compatibility on the intersection suffices by unitary character extension. Indeed a principal discrepancy must be fixed by $a$ by looking away from the prescribed places. Ramification elsewhere is allowed and does not affect the automatic tests in §2.

The distinct labels keep the first induction cuspidal even over $K$ (the quadratic fields $K,M$ over $L$ are distinct), and distinguish the conjugate blocks even there. The second induction is cuspidal by the distinct conjugates. Take the all-plus constituent to obtain an actual occurrence in each construction. The conclusions compare multiplicities of two different right representations, not two copies of a global Whittaker functional.

## 4. Why the multiplier 29 alone does not isolate 29

With $B=29b$ the unit conjugate at 17 is now nonsquare. One $\delta_w$ is unramified quadratic, the other ramified quadratic, and their product is $\eta_v^*$. Neither induced parameter can have the extra vertical self-twist with the stated scalar prescription.

At the ramified completion the required pullback is unramified quadratic (the inducing quadratic twist disappears). Yet the conjugate ratio on $u$ is $\delta_w(-1)=1$. At the unramified quadratic completion take a Teichmüller generator $x$ of the residue units of order $17^2-1$. Then $x^{18}$ is a base unit, so $\kappa_w(x)^{18}=1$. The ratio $\kappa_w(x)^{16}$ has odd order, whereas the pullback of the ramified vertical character is $-1$ on $x$ since its norm generates the base residue units. In each case the target pullback is nontrivial and cannot interchange the two conjugate characters. Thus the original failure at 29 remains valid, but 17 cannot be ignored.

This note is a paper argument subject to the stated restriction inputs, not a Lean verification.