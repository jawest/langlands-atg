"""Offline Manin-symbol certificate for the signed level-10880 form.
Run python jl_unit729.py without -O. Python 3.10+, NumPy and SciPy.
Only integer arithmetic in the certificate. Both involution signs are tested.
"""
import itertools
import sys
import time
import resource
import numpy as np
import scipy
import scipy.sparse as sp

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

start = time.monotonic()
print(sys.version, np.__version__, scipy.__version__)
N = 10880
mods = (128, 5, 17)
primes = (2, 5, 17)


def crt(t):
    return sum(x*(N//m)*pow(N//m, -1, m) for x, m in zip(t, mods)) % N


# Canonical primitive rows with right action on the argument of a function.
rows = [[(x, 1) for x in range(m)] + [(1, x) for x in range(0, m, p)]
        for m, p in zip(mods, primes)]
pairs = [(crt(x), crt(y)) for x, y in
         (zip(*t) for t in itertools.product(*rows))]
n = len(pairs)
assert n == 20736 and len(set(pairs)) == n
X, Y = np.array(pairs, dtype=np.int64).T


def act(a, b, c, d):
    x, y = a*X+c*Y, b*X+d*Y
    idx = np.zeros(n, dtype=np.int64)
    # The discarded unit at 128 determines the quadratic character (2/.).
    u = np.where(y % 2, y, x) % 8
    sign = np.where((u == 1) | (u == 7), 1, -1).astype(np.int64)
    for m, p, row in zip(mods, primes, rows):
        inv = np.array([pow(i, -1, m) if i % p else 0 for i in range(m)])
        idx = idx*len(row) + np.where(y % p, x*inv[y % m] % m,
                                       m+(y*inv[x % m] % m)//p)
        sign[(x % p == 0) & (y % p == 0)] = 0
    return sp.csr_matrix((sign, (np.arange(n), idx)), shape=(n, n))


I = sp.eye(n, dtype=np.int64, format="csr")
S = act(0, -1, 1, 0)
R = act(0, -1, 1, -1)
J = act(-1, 0, 0, 1)
for A in (S@S, R@R@R, J@J, act(1, 0, 0, 1), -act(3, 0, 0, 3)):
    assert (A-I).nnz == 0


def manin(sign):
    # Sparse triangular elimination over Z/729. A nonunit pivot aborts.
    E = sp.vstack((I+S, I-sign*J, I+R+R@R), format="csr")
    E.sum_duplicates()
    pivot = {}
    for i in range(E.shape[0]):
        sl = slice(E.indptr[i], E.indptr[i+1])
        v = {int(k): int(a) for k, a in zip(E.indices[sl], E.data[sl]) if a}
        while v:
            k = max(v)
            a = v.pop(k)
            if k not in pivot:
                assert a % 3
                inv = pow(a, -1, 729)
                pivot[k] = {j: (-inv*b+364) % 729-364 for j, b in v.items()}
                break
            for j, b in pivot[k].items():
                z = (v.get(j, 0)+a*b+364) % 729-364
                if z:
                    v[j] = z
                else:
                    v.pop(j, None)
    free, expansions, rr, cc, values = [], [], [], [], []
    for i in range(n):
        if i not in pivot:
            v = {len(free): 1}
            free.append(i)
        else:
            v = {}
            for k, a in pivot[i].items():
                for j, b in expansions[k].items():
                    v[j] = (v.get(j, 0)+a*b+364) % 729-364
            v = {j: b for j, b in v.items() if b}
        expansions.append(v)
        for j, b in v.items():
            rr.append(i)
            cc.append(j)
            values.append(b)
    B = sp.csr_matrix((values, (rr, cc)), shape=(n, len(free)), dtype=np.int64)
    assert not np.any((E@B).data % 729)
    assert (B[free]-sp.eye(len(free), dtype=np.int64)).nnz == 0
    return free, B


def hecke(p, free, B):
    # Merel, all a>b>=0, d>c>=0, ad-bc=p. Both a and d are <=p.
    A = 0*I
    count = 0
    for a in range(1, p+1):
        for b in range(a):
            for c in range(p):
                d, rem = divmod(p+b*c, a)
                if not rem and d > c:
                    A += act(a, b, c, d)
                    count += 1
    Q = A[free]@B
    assert not np.any((A@B-B@Q).data % 729)
    print("Hecke", p, "matrices", count, "nnz", Q.nnz)
    return (Q.toarray() % 729).astype(np.int64)


def kernel(A):
    # F3 RREF by panels of at most 64 rows. Each panel is fully reduced
    # internally before its pivot columns are cleared in the remaining rows.
    M = (A % 3).astype(np.int64)
    m, h = M.shape
    cols = np.arange(h)
    r = 0
    while r < min(m, h):
        lo, hi = r, min(m, r+64)
        for i in range(lo, hi):
            v = M[i, r:]
            if not v.any():
                continue
            j = r+v.argmax()
            if i != r:
                M[[i, r]] = M[[r, i]]
            if j != r:
                M[:, [j, r]] = M[:, [r, j]]
                cols[[j, r]] = cols[[r, j]]
            M[r] = M[r]*M[r, r] % 3
            w = M[lo:hi, r:r+1].copy()
            w[r-lo] = 0
            M[lo:hi] = (M[lo:hi]-w*M[r:r+1]) % 3
            r += 1
        if r == lo:
            a = np.flatnonzero(np.any(M[hi:, r:], axis=1))
            if not len(a):
                break
            k = min(len(a), 64)
            M[np.r_[r:r+k, hi+a[:k]]] = M[np.r_[hi+a[:k], r:r+k]]
            continue
        for a, b in ((0, lo), (hi, m)):
            if b > a:
                W = sp.csr_matrix(M[a:b, lo:r])
                M[a:b, r:] = (M[a:b, r:]-W@M[lo:r, r:]) % 3
                M[a:b, lo:r] = 0
    assert np.array_equal(M[:r, :r], np.eye(r, dtype=np.int64))
    assert not M[r:].any()
    Z = np.vstack((-M[:r, r:], np.eye(h-r, dtype=np.int64))) % 3
    Z = Z[cols.argsort()]
    assert not np.any(((A % 3)@Z) % 3)
    return Z


def joint(mats):
    L = kernel(mats[0])
    dims = [L.shape[1]]
    for A in mats[1:]:
        L = L@kernel((A % 3)@L) % 3
        dims.append(L.shape[1])
    return L, dims

def residual_trace(p):
    roots = sum((x**4-2*x*x-2) % p == 0 for x in range(p))
    return roots - 2*int(pow(3, (p-1)//2, p) == 1)


def run(sign):
    t = time.monotonic()
    free, B = manin(sign)
    d = len(free)
    print("sign", sign, "free", d, "basis nnz", B.nnz)
    assert d == (1736 if sign == 1 else 1720)
    T3, U, U17, T7, T11 = [hecke(p, free, B) for p in (3, 5, 17, 7, 11)]
    # After mod-729 reduction even a dense product has entries <=1736*728**2.
    Id = np.eye(d, dtype=np.int64)
    ops = [(T3-61*Id) % 729, (U17+Id) % 729,
           (sp.csr_matrix(U)@U+Id) % 729, T7, (T11-37*Id) % 729]
    assert (7-1) % 3 == 0
    assert residual_trace(7) == 0 and residual_trace(11) == -2
    L, dims = joint(ops)
    print("residual kernel dimensions", dims)
    assert dims == [78 if sign == 1 else 74, 50, 26, 16, 2]
    v = L[:, :1].copy()
    u = U@v % 3
    assert kernel(np.hstack((v, u))).shape[1] == 0
    assert all(not np.any(A@u % 3) for A in ops)
    # For q=3,9 solve the affine digit system using one extra column.
    # Unknowns w, three scalar corrections, three U corrections, homogenizer.
    for q in (3, 9, 27, 81, 243):
        mats = []
        for j, A in enumerate(ops):
            rhs = A@v
            assert not np.any(rhs % q)
            extra = np.zeros((d, 6), dtype=np.int64)
            if j in (0, 3, 4):
                k = (0, 3, 4).index(j)
                extra[:, k:k+1] = -v % 3
                extra[:, k+3:k+4] = -u % 3
            mats.append(np.hstack((A, extra, rhs//q)) % 3)
        if q == 3:
            H, hdims = joint([A[:, :-1] for A in mats])
            print("homogeneous kernel dimensions", hdims)
            assert hdims == [84 if sign == 1 else 80, 54, 30, 18, 2]
            assert not H[d:].any()
        Z, zdims = joint(mats)
        print("digit", q, "augmented kernel dimensions", zdims)
        assert zdims == [85 if sign == 1 else 81, 55, 31, 19, 3]
        assert Z[-1].any()
        z = Z[:, np.flatnonzero(Z[-1])[0]]
        z = z*z[-1] % 3
        assert z[-1] == 1
        for k,j in enumerate((0,3,4)):
            ops[j]=(ops[j]-q*(z[d+k]*Id+z[d+k+3]*U))%729
        v = v+q*z[:d, None]
        assert all(not np.any(A@v % (3*q)) for A in ops)
        print("modulus", 3*q, "unique digit corrections", z[d:-1].tolist())
    # v-i Uv is an i-eigenvector. Also check every equation on its conjugate.
    uv = U@v % 729
    assert not np.any((U@uv+v) % 729)
    for A in ops:
        assert not np.any(A@v % 729) and not np.any(A@uv % 729)
    assert np.array_equal((T3-ops[0])%729,628*Id)
    assert np.array_equal((T7-ops[3])%729,0*Id)
    assert np.array_equal((T11-ops[4])%729,442*Id)
    assert (37**2 - 628*37 - 3)%729==0
    print("verified a3=628, a7=0, a11=442; ordinary root 37 modulo 729")
    print("elapsed seconds", round(time.monotonic()-t, 3))


for sign in (1, -1):
    run(sign)
print("PASS", round(time.monotonic()-start, 3), "seconds",
      resource.getrusage(resource.RUSAGE_SELF).ru_maxrss, "peak RSS (KiB on Linux)")

