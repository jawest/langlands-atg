# The repeated-adjoint family for split G₂

This is a finite localization result for the diagonal index-four \(A_1\) family. It is a deduction from the global generic-extension theta theorem of Takanashi and the finite local theta and Langlands correspondence of Gan–Savin. It is not a new proof of those inputs or an end-to-end Lean result.

## Statement

Let \(F\) be a number field and let \(\pi\) be a unitary cuspidal automorphic representation of \(\mathrm{GL}_2(\mathbf A_F)\) with cuspidal adjoint transfer \(\tau=\operatorname{Ad}\pi\). Write \(j:\mathrm{SL}_3(\mathbf C)\hookrightarrow G_2(\mathbf C)\) for the long-root inclusion and \(r_7\) for the standard representation. The composite of the three-dimensional adjoint representation of \(\mathrm{PGL}_2\) with \(j\) is the diagonal index-four \(A_1\). Indeed on the \(\mathrm{SL}_2\) coroot the normalized trace-form ratio is \( (2^2+0^2+(-2)^2)/(1^2+(-1)^2)=4\), and the long-root \(A_2\) has index one.

There is a globally generic cuspidal theta lift on split \(G_2(\mathbf A_F)\), with weak standard isobaric transfer \(1\boxplus\tau\boxplus\tau\). Every globally generic irreducible constituent receiving nonzero projection from this theta space has, at each finite \(v\),
\[
\phi_{\sigma_v}\sim_{G_2(\mathbf C)} j\circ\operatorname{Ad}\phi_{\pi_v},
\qquad
r_7\circ\phi_{\sigma_v}\simeq
1\oplus\operatorname{Ad}\phi_{\pi_v}\oplus\operatorname{Ad}\phi_{\pi_v}.
\]
These are full Weil–Deligne parameters, including inertia and monodromy. No use is made of the pinned arithmetic GL reciprocity theorem for this automorphic assertion.

## Proof

The adjoint transfer \(\tau=\operatorname{Sym}^2\pi\otimes\omega_\pi^{-1}\) has trivial central character and is self-dual. [Gelbart–Jacquet, Definition 3.1.3, Propositions 3.2–3.3 and Theorem 9.3](https://www.numdam.org/article/ASENS_1978_4_11_4_471_0.pdf) give the adjoint lift. The local defining factor identities are those of the adjoint parameter: \(\phi_{\pi_v}\otimes\phi_{\pi_v}^\vee=1\oplus\operatorname{Ad}\phi_{\pi_v}\), and the GL local correspondence matches the factors used in the definition, including character twists. Thus the local uniqueness statement identifies the full local parameter of \(\tau_v\).

Take the positive (Whittaker-normalized) extension of each \(\tau_v\) to \(\mathrm{PGL}_3\rtimes C_2\). These local signs satisfy the global constraint. [Takanashi, Definition 17.4 and Theorem 17.5](https://arxiv.org/pdf/2609.19439v5#page=29) explicitly allow a self-dual cuspidal input: the split \(E_6\) theta space is cuspidal and its globally generic projection is nonzero. This preprint theorem is the global input; the separate trace-formula hypotheses of its packet classification are not needed for this forward theta step.

A nonzero global pairing of the theta space against the contragredient of \(\sigma\) yields a nonzero local theta pairing at each place by fixing the vectors away from that place. At finite \(v\), local Howe duality identifies the generic quotient of the positive lift by [Gan–Savin, Theorem 8.5](https://arxiv.org/pdf/2102.00372#page=27). The [Gan–Savin local correspondence, §3.2](https://arxiv.org/pdf/2209.07346#page=11) gives \(j\circ\phi_{\tau_v}\), with its Deligne action. The restriction of \(r_7\) to the long-root subgroup is \(1\oplus U\oplus U^\vee\), with \(U\) its defining three-space. Since the adjoint pairing identifies \(U\) with \(U^\vee\) along the parameter, the standard formula follows. In Frobenius-semisimple Weil–Deligne coordinates the monodromy in the two dual spaces is \(N_\tau\) and \(-{}^tN_\tau\).

## Why the repeated constituent matters

The natural route through a *cuspidal* \(\mathrm{Sp}_6\) intermediate with the same standard weak transfer cannot work. In the discrete classification, \(1[1]\oplus\tau[1]\oplus\tau[1]\) is not discrete, because a simple constituent is repeated. Replacing it by \(1[1]\oplus\tau[2]\) would instead insert the exponents \(+1/2,-1/2\), changing the weak transfer. The direct split \(E_6\) lift needs no such intermediate. Compare the equal-input case of [Takanashi, Theorems 32.1 and 33.1](https://arxiv.org/pdf/2609.19439v5#page=78), which uses the adjoint input directly and places it in the broader packet picture under that preprint's trace-formula assumptions.

For example, at a finite place where the degree-two input is an unramified twist of Steinberg, the adjoint parameter is \(S_3\), with \(S_3\) the three-dimensional irreducible representation of the Deligne \(\mathrm{SL}_2\). The local standard parameter is \(1\oplus S_3\oplus S_3\); its nilpotent partition is \((3,3,1)\), with \(\operatorname{rank}N=4\) and \(\operatorname{rank}N^2=2\). Taking only the Frobenius polynomial would lose this comparison.

The result concerns actual theta constituents. It does not identify arbitrary globally generic representations with the same weak transfer, prove an unrestricted all-place uniqueness statement, or produce a \(G_2\)-valued geometric Galois parameter independently of the degree-two arithmetic input.
