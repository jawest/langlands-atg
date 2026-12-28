# A depth-81 four-column block on nine split GL₂ legs

Use $\mathcal O=\mathbf Z_3$, the split geometry over $\mathbf F_4$, one primitive tame pro-3 generator and an arithmetic lift transported compatibly to $\mathbf F_{256}$. Write $F=F_4$ for transport of a geometric map by the actual arrows on its source and target, and $\Delta=F-1$. Thus $F_{256}=F^4$. A bar denotes reduction and $\Pi$ the modular regular projection over $k=\overline{\mathbf F}_3$.

**Result.** The four successive columns survive on geometric point Hom both before and after projection. On their marked basis $F_4=1+D$, $F_{256}=1+D+D^3$ for a single downshift $D$ of size four. On the full point Hom the difference has rank one. This is a pair test, not a universal improvement. The first center already fails stability at 2.

## Objects and signed columns


Let $X_n=J^{\star n}$ for the integral standard minuscule central sheaf, $B=(\operatorname{im}N_1)^{\rm sat}$ and $Y=X_n/B$. Saturation removes the 3-power torsion of the quotient. These constructions are taken in the ordinary integral perverse heart. $X_n,B,Y$ are flat. The inclusion $B\subseteq\ker N_1$ follows from $N_1^2=0$ and flatness of $X_n$. After reduction and exact projection, $\Pi\bar B$ is between the image and kernel of the first-letter nilpotent. These coincide. With $W=ke+kv$, $Nv=e$, $Ne=0$, $L=ke$ and $k=\overline{\mathbf F}_3$ one obtains
\[
 \Pi\bar Y=(W/L)\otimes W^{\otimes(n-1)}.
\]
The induced map back to $\Pi\bar X_n$ from $N_1$ is monic, hence injective on projected point Hom. Unprojected modular point Hom injects into projected point Hom by exactness and preservation of the point simple.

The geometric inputs are those of the split two-leg comparison and point construction. In [Achar–Riche](https://lmbp.uca.fr/~riche/central.pdf) §§2.2.4, 5.3.1 and 9.5 the node supports the image of $N=m_J-1$, and inverse rotation acts trivially on that point, giving $N^2=0$ integrally. The shifted exact central functor and the corrected tensor symmetry of §§1.3 and 3.4–5 supply the powers and the determinant point map $z:Z\to X_2$. At coefficient three the alternating projector $(1-\tau)/2$ exists. It is supported at the determinant point on the spherical side, since the corrected exchange is $+1$ on the open shifted line by the action on top cohomology. The scalar modification specializes as a point, and $z$ projects to $ve-ev$. The maximal point inclusion $I\to J$ projects to $e$ up to scalar. Indeed its quotient has no point subobject and is flat since its 3-kernel is supported at the point. The reduced point inclusion contains the projected image of $N$ and is killed by $N$, proving the assertion. These are maps before projection.


Use [BRR v2](https://arxiv.org/pdf/2005.05583v2), Proposition 5.2, Theorem 5.4, Corollary 9.3 and Proposition 9.4 only after reduction. All maps here are constructed in the integral perverse category before applying the exact projection after reduction. For clarity, $X_2$ denotes the square, $X_9$ the ninth power, and here $Y$ always uses $n=9$.


Take $n=9$, $V=Z^{\star4}\star J$. For $i=0,1,2,3$ use the maps $f_i:V\to Y$ obtained by four consecutive alternating cups and identity on leg nine, then applying $N_3,N_5,\ldots,N_{2i+1}$ (empty for $i=0$), then quotienting. They have the stated weights. In $\Pi\bar Y$, their columns on the last letter $w$ are
\[
   [v]\, e\, (ee)^{\otimes i}(ve-ev)^{\otimes(3-i)} w .
\]
This follows from $N(v)=e$, the positive sign on the first term, and the removal of $e$ on the first leg. The four copies of $W$ are jointly independent by disjoint word supports.


## The coefficient that was lost at depth 27

Put $f=\sum f_i$, $x_i=(4^i-1)/3$, $g_t=\sum x_i^t f_i$, with $g_0=f$. Then $\Delta^t f=3^t g_t$. Define
\[
 h=(g_3-g_1)/3=\sum_i h_i f_i,\quad
 x=(0,1,5,21),\qquad h_i=(x_i^3-x_i)/3,\quad (h_i)=(0,0,40,3080).
\]
The fraction means an integral combination in the ambient Hom. The crucial identity there is
\[
                   \Delta^3 f=9\Delta f+81h.
\]
The matrix with columns $1,x,x^2,(x^3-x)/3$ has unit determinant over $\mathcal O$: in rows $0,1,2$ the first three give a Vandermonde minor on residues $0,1,2$, and subtracting row zero from row three leaves last coefficient $2$ modulo three and zeros elsewhere. Thus subtracting $9\Delta f$ from the last orbit column gives Smith orders $0,1,2,4$ in these multiplicity coordinates. The identical orders hold for $f,Ff,F^2f,F^3f$ by the unimodular binomial change. This is still only an ambient computation.

## Integral inverse images and survival in the target

Form
\[
 \Lambda=81Y+\sum_{t=0}^3\operatorname{im}(\Delta^t f)
        =81Y+\operatorname{im}(g_0)+\operatorname{im}(3g_1)+\operatorname{im}(9g_2).
\]
Indeed $\Delta^3 f$ was redundant as a generator modulo $81Y$. It need not vanish modulo $3\Lambda$. Stability in both directions follows by unitriangular transport on the four columns modulo $81Y$, since $\Delta^4 f=81g_4$. The stable intermediate lattices $S_t=\Lambda+3^tY$ for $t=0,\ldots,4$ are successive inverse images of $S_{t+1}/3S_t$ in $S_t/3S_t$. They are flat as subobjects. The first center has projected rank two with nontrivial translation, from $\bar g_0$.

Consider the epimorphism from the generating columns $g_0,3g_1,9g_2,81\,\mathrm{id}_Y$ after reduction and projection,
\[
 E:(\Pi\bar V)^3\oplus\Pi\bar Y\twoheadrightarrow \Pi\bar\Lambda .
\]
Each step preserves dimension. Indeed for $C=S_{t+1}/3S_t$, multiplication by three gives the kernel $\bar S_t/C$ of $\bar S_{t+1}\to C$, followed by exact projection. Thus $\dim\Pi\bar\Lambda=256$. The kernel of $E$ has dimension six and contains the three independent copies of $\Pi\bar V$ in its last summand from $\bar g_0,\bar g_1,\bar g_2$, since $81g_i$ factors through $3\Lambda$ for $i=0,1,2$. These exhaust the kernel. In particular $81Y$ has projected image of dimension 250 in the modified reduction, proving $27Y\not\subseteq\Lambda$.

The fourth column reduces in this presentation to the image of $\bar h$ in the last summand. The unit determinant and the independent signed word columns prove it injective there modulo the kernel. Consequently all four copies of $\Pi\bar V$ are independent in $\Pi\bar\Lambda$. This proves survival in the modified reduction, even though the ambient reduction of each positive difference is zero.

## Actual point Hom and normalization

Precompose the four columns by the ordinary point map $i:Z^{\star4}\star I\to V$ from $I\hookrightarrow J$. This inclusion has the induced arrow, so $F(i)=i$. Write $c_t$ for the reductions of $(\Delta^t f)i$ as maps into $\Lambda$. They remain independent after projection and hence are independent before projection as well. On geometric Hom,
\[
  \Delta c_0=c_1,\quad\Delta c_1=c_2,\quad
  \Delta c_2=c_3,\quad\Delta c_3=0.
\]
The last equality follows because $g_4-g_2$ is divisible by three in the ambient Hom and $81g_2$ factors through $3\Lambda$. This calculation uses actual map transport without changing any arrow. In characteristic three $(1+D)^4=1+D+D^3$ for $D^4=0$. Thus $(F_{256}-F_4)c_0=c_3$ with positive sign. Both operators have the same Jordan type on the four columns.

For the full Hom rank, use the [split signed Weil bridge](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md). Under a common tensor identification the ordinary standard arrow is $c\in C=\operatorname{Cent}(1+N)$ since $4=1$ in $k$. The split GL₂ centralizer is commutative, and the induced automorphism of $C$ is trivial as seen on the faithful standard. On every projected object $A$ divide its transported matrix $w_A$ by the functorial action, replacing it by $\rho_A(c)^{-1}w_A$. This common multiplication leaves Hom transport unchanged by naturality. **It is not conjugation of a nonidentity matrix to identity.** Ordinary tensor objects and their induced subquotients then have identity normalized arrow. In particular this applies to $V,Y$ and the point source, without assuming it for $\Lambda$.

In this normalization the last summand's image under $E$ is fixed, since $81\,\mathrm{id}_Y$ into $\Lambda$ is equivariant. The three remaining summands map successively under the difference to the next column, ending in the surviving fourth copy. Hence the cube of the difference has image precisely a copy of $\Pi\bar V$, its fourth power vanishes, and $F_{256}-F_4$ on maps out of the point factors through this same copy. The two operators also have identical Jordan types on the full point Hom, since replacing $D$ by $D(1+D^2)$ leaves the ranks of all its powers unchanged. The point Hom of the cubic image is one-dimensional by the translation kernel on the last standard leg. The exhibited nonzero image gives rank exactly one after projection, and also before projection by injectivity on point Hom.

## The obstruction at depth 27

Suppose $27Y\subseteq\Lambda\subseteq Y$ is flat with restricted Weil arrow. Assume it is generated by $27Y$ and the images of finitely many $f:V\to Y$ from flat ordinary sources. Each $f$ must admit an **integral** decomposition $\sum_i f_i$ in the ambient Hom with $F(f_i)=4^i f_i$ for integer $i$. The individual terms need not land inside $\Lambda$. The hypothesis includes the orbit span of any such maps together with $27Y$.

Put $\Delta=F-1$ on maps. For each summand,
\[
  (4^i-1)^3-9(4^i-1)=27(x_i^3-x_i)\in81\mathcal O,\qquad
 x_i=(4^i-1)/3.
\]
Consequently $\Delta^3 f-9\Delta f$ factors through $81Y\subseteq3\Lambda$. Also $\Delta f$ lands in $\Lambda$, so $\Delta^3 f$ is zero after reduction **in the modified target**. The extra generator $27\,\mathrm{id}_Y:Y\to\Lambda$ has $\Delta=0$. Thus all reduced generator maps intertwine third powers of Frobenius in characteristic three. They are jointly epic by right exact reduction and exact projection. Since each source has identity in the common gauge, the cube of the modified Frobenius is identity on the full projected object in that gauge. Hence $(F-1)^3=0$ and $F^4=F$ on point Hom, including classes which do not lift. This uses an epimorphism on objects, not surjectivity after applying point Hom.

The same nine-leg construction at depth 27 uses $27Y$ and the first three orbit columns. In the epimorphism on the reduction, their three divided companions again give the six-dimensional kernel in the last summand. The first three columns therefore survive, and the identity $\Delta^3 f=9\Delta f+81h$ vanishes after reduction since $81Y\subseteq3\Lambda$. This gives a size-three block at depth 27, with no distinction between the fields. The third power need not vanish at depth 81, as the main result shows. The depth-27 obstruction is not claimed for nonpoint centers without the integral eigenmap presentation.

## Why the result is pair-specific

On the underlying split model with slope 2, transport would send $\bar g_0$ to the sum of the four $\bar f_i$ with coefficients $1,-1,1,-1$. Its projected image differs from the original diagonal copy by independence of the four columns. Thus the first center is not stable at 2. The construction is defined over 4 and its compatible extensions and does not affect the twelve-leg universal theorem. There is no assertion of minimal legs among pair tests or of integral BRR.

Run **python3 gl2-depth81.py** with assertions enabled. It checks every signed translation coefficient on the word columns, the missing divided direction, the failure at 2, both Smith profiles by minors, and the four-column Frobenius matrices. The perverse inverse-image and quotient argument supplies the geometric comparison.
