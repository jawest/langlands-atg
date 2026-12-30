# Coefficient fields for the short-root $G_2$ cup construction

**Addendum.** Retain the packet and local orbit inputs of Parts I–II. For every prime $\ell\notin\{7,11,5081\}$, one field $L/\mathbf Q_\ell$ suffices for geometric realizations of all eight negative-label cusps of Part II. Comparison is with the ordinary unenhanced Frobenius-semisimple $G_2$ Weil–Deligne classes at every finite place, including $\ell$, retaining monodromy.

| Good coefficient prime | Sufficient field or degree bound |
|---|---|
| $\ell=2,5$ | $\mathbf Q_\ell(\sqrt[3]{\ell})$, degree at most three |
| $\ell=3$ | Degree at most nine |
| $\ell>5$, $\ell\equiv2\pmod3$ | $\mathbf Q_\ell$, including $\ell=17$ |
| Other good primes | Degree at most nine |

**Proof.** The [good-prime argument](g2-short-root-cup-coefficients.md) gives a rationalized class crystalline at $\ell$, nonzero at $7,11$ and zero at $5081$. Only the two equations $c_p^3=-27a_pd_p^2/4$ for $p=7,11$ require adjunctions. Choosing one root of each gives the common bound $3^2$. When $\ell\equiv2\pmod3$, cubing is bijective on $\mathbf Z_\ell^\times$ by reduction and Hensel's lemma. Thus for $\ell=2,5$, writing each right side as $\ell^m u$ gives a cube root $(\sqrt[3]{\ell})^m\sqrt[3]{u}$ in the same field. For good $\ell>5$ the two right sides are units in the integral normalization of Part II, since the Tate valuations are five, the local classes are generators and $7^2-1=48$, $11^2-1=120$. This gives the stated base field when $\ell\equiv2\pmod3$.

The [bad-prime addendum](g2-short-root-cup-bad-primes.md) treats the other three coefficient primes. No compatibility across coefficient primes, enhancements or full real-place comparison is claimed.
