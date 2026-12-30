# Regular CM Soudry fibres at cyclotomic coefficient primes

Retain the regular CM hypotheses and finite Weil–Deligne comparison of the Soudry extension-fibre theorem, allowing \(E\subset F(\mu_{\ell^\infty})\). Write \(F=E^+\), \(d=[F:\mathbf Q]\), \(k=\overline{\mathbf Q}_\ell\), \(\alpha=\theta_\ell/\theta_\ell^c\), and \(\gamma=(\theta/\theta^c)^{-1}\). Fix a nonempty set \(S\) of negative finite labels with \(\theta_v=\theta_v^c\), comprising \(a\) nonsplit and \(b\) split places, \(s=a+b\). We compare ordinary Frobenius-semisimplified WD classes, including above \(\ell\), with multiplier fixed.

**Descent.** Suppose \(K\subset E\) is CM, \(K\not\subset K^+(\mu_{\ell^\infty})\), and \(E/K\) is Galois with elementary abelian 2-group \(H\). Suppose \(\gamma=\gamma_0\circ N_{E/K}\) for a unitary type \(A_0\) character with \(\gamma_0\gamma_0^c=1\) and nonzero integral infinity exponents of constant parity. For its realization \(\beta\), Shapiro gives
\[
 D:=H_f^1(E,\alpha^{-1})\simeq
 \bigoplus_{\eta\in\widehat H}H_f^1(K,\beta\eta)=0.
\]
Indeed, away from \(\ell\), Mackey restriction to inertia identifies the unramified condition with vanishing on the inertia subgroups upstairs. Above \(\ell\), the projection formula for induction with \(B_{\rm cris}\) identifies the kernels defining \(f\), also at ramified places. Sum over all completions. The character idempotents exist in characteristic zero. Complex conjugation centralizes \(H\), so each quadratic or trivial twist preserves the conjugate product and infinity exponents. Apply [Newton–Thorne, *Adjoint Selmer groups of automorphic Galois representations of unitary type*, JEMS 25 (2023), Theorem 5.7, p. 1964](https://ems.press/content/serial-article-files/32858#page=46) over \(K\) to each summand. The residue calculation of §§4.5–4.6 of the Soudry companion now gives full residue freedom and zero primal kernel. The smooth irreducible rational isometry fibre has dimension \(d-2+2s\).

**An infinite family.** For each prime \(\ell\equiv3\bmod4\) take \(K=\mathbf Q(i)\), \(F=\mathbf Q(\sqrt\ell)\), \(E=F(i)\). The quadratic subfield of \(\mathbf Q(\mu_\ell)\) is \(\mathbf Q(\sqrt{-\ell})\), so \(E\subset F(\mu_\ell)\), whereas ramification at 2 excludes \(K\) from the rational \(\ell\)-power tower. Take \(\theta=\lambda\circ N_{E/K}\) with \(\lambda((z))=(\bar z/z)^2\) and inverse infinity factor on principal idèles. Gaussian units leave the formula invariant. Then \(\gamma_0=\lambda^{-2}\) has exponents of absolute value four. At \(\ell\) the Gaussian completion is unramified quadratic and the real quadratic completion ramified. The inducing complex character is unramified with uniformizer value one, so the nonsplit coefficient place is eligible. For \(\ell=3\), the prime 7 is inert in both quadratic subfields \(F,K\), giving a split eligible place over \(F\) with both characters trivial. Selecting both places gives dimension four. The fields vary with \(\ell\).

**General rank test.** Put
\[
 R=\bigoplus_{u\mid S} H_g^1(E_u,\alpha(1))/H_f^1(E_u,\alpha(1)),
 \qquad L:D\longrightarrow R^\vee
\]
for localization modulo \(H_e^1\) under local Tate duality. Write \(t=\operatorname{rank}L\) and delete both coordinates above a split \(v\) to form \(L_{\widehat v}\). By the companion's annihilator formula (8), the possible induced residues are \(P=(\operatorname{im}L)^\perp\). Their projection to the split pair has dimension \(2-t+\operatorname{rank}L_{\widehat v}\). Thus the fibre is nonempty exactly when
\[
 t-\operatorname{rank}L_{\widehat v}\le1
 \quad\text{for every split }v\in S.
\]
Indeed a zero pair precludes rank one. Otherwise one vector avoids all zero projections over the infinite field \(k\), and scalar valuations independently solve \(B_v^2=A_vC_v\) at split places and avoid the determinant roots elsewhere.

Greenberg–Wiles gives primal kernel dimension \(\dim D\) by cancellation of the \(d\) tangent and \(d\) complex terms. Before imposing the split equations the base is \(\mathbf A^{d-1+\dim D}\times P\times\mathbf A^a\), with \(\dim P=a+2b-t\). Adjoining the \(b\) split scalar coordinates by their monic quadratics gives a finite free cover of rank \(2^b\) **before reduction and open restriction**. Flat going-down and finiteness give every component the base dimension. Reduction can decrease the degree but preserves components. Removing zero split triples and singular nonsplit arrows preserves the dimension of each surviving component. Normalizing one nonzero coordinate for the common projectivization gives every component of the nonempty reduced coarse fibre dimension
\[
 \boxed{d-2+2s+\dim\ker L}.
\]
General vanishing of \(D\) in the cyclotomic containment case remains open here.
