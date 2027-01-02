# Offline checks for the nonunit progression

Use Linux, a C++17 compiler and Python with NumPy, SciPy, and SymPy.
Tested on Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0.
Run from this directory without Python optimization.

    sha256sum -c SHA256SUMS
    g++ -O3 -march=native -shared -fPIC elim.cpp -o elim.so
    python -u reciprocity.py
    python -u weight2.py
    python -u weight20.py
    python -u weight20.py minus

Rebuild elim.so locally. No external data, modular-form database or network is used.
The weight-two script checks both signs in one invocation. Each weight-twenty
run checks one sign. The matrices are computed from scratch and discarded.
Allow roughly six minutes and 2 GiB RAM running sequentially on an ordinary
Linux host. The timings printed are measured wall times in seconds and the
peak RSS is KiB on Linux.

## What is verified

The arithmetic checks in reciprocity.py are the norm and local residue
computations for a reciprocity argument over the field K(sqrt(-6)).
They also verify the unit-root arithmetic after the two Hecke calculations.

The weight-two calculation gives a3=628, a7=0, a11=442 modulo 729.
The unit root is 37. The weight-twenty calculation gives a3=523,
a7=621 U5, a11=91 modulo 729. The unit root is 523.
The coefficients at weight twenty are stored in rows for 3,7,11
as ordered pairs relative to (1,U5). The 5 and 17 equations are
U5^2=-5^18 and U17=-(-17)^9 in weight twenty. All of this uses
level 10880, character (8/.), and residual a3=1, a7=0, a11=-2.

We use dual Manin symbols on primitive rows normalized by the character.
Merel matrices M=(a,b;c,d) have a>b>=0, d>c>=0, ad-bc=p. Use right
multiplication of row arguments, omit nonprimitive output, and substitute
(aX+bY,cX+dY) in homogeneous test polynomials. See Stein, Modular Forms,
formula (8.3.3), Proposition 8.7, and Theorems 8.20 and 8.22 on the
integration pairing. The eigenform is accounted for by the integration
functional, scaled over the coefficient DVR to a primitive solution.

The weight-twenty program uses moments dual to X^i Y^(18-i).
Modulo three T3 has image in the span of the four evaluations at
(1,0),(0,1),(1,1),(1,2). This follows because each determinant-three
matrix has rank one modulo three. The program checks this matrix identity.
E embeds four evaluation coordinates and proj is a left inverse modulo three.
Reduced actions on these evaluations are checked against the full
polynomial substitutions. A residual T3 eigenfunction of eigenvalue one
must be in this submodule. The reduced Manin nullspace has dimensions
6928 and 6896 for plus and minus, respectively. Its T3-1 kernel has
dimensions 78 and 74. The remaining successive kernel dimensions are
50, 26, 16, 2 for both signs.

At a lifting digit q=3,9,27,81,243, the unknown correction outside the
evaluation submodule is already forced by the T3 equation because the
residual operator T3-1 is minus the identity on the quotient. This is
w0. The inhomogeneous Manin system is solved next, giving wp.
The remaining free variables are in the homogeneous reduced Manin
space. We impose T3 by augmented reduction over F3 (elim.cpp), then
the four other constraints. Each step uses six unknown eigenvalue digits
plus one homogenizing coordinate. Restricted equations are necessary
conditions, and the reconstructed lifts are verified on the full module.
The augmented kernel has dimension three with nonzero homogenizer.
All six eigenvalue digits are forced, as verified by the vanishing of
the difference of their rows and the chosen digit vector times the
homogenizer row. The two free dimensions are exactly changes of scalar
in the residual F9 eigenline. U5^2=-1 modulo three makes v,U5 v
independent. Thus the actual eigenvector can be rescaled at each digit
to coincide with the chosen solution through that precision.

The C++ helper reduces [A|I] over F3 with two disjoint bit masks
for the positive and negative entries. Matrix products outside this
helper are integer products. The large coefficient substitutions use
Python integers before reducing modulo 729. The retained integer moment
actions use int64. The reduced linear systems use int32, with entries
reduced modulo 3 and dimensions below 100000.

These scripts do not prove modularity, class field theory, or the local
and global deformation results. They supply the finite computations for
the corresponding mathematical argument.
