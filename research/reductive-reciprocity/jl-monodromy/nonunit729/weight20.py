"""Signed weight 20. Build elim.so as in README. Run python -u weight20.py [minus]."""
import itertools
import sys
import time
import resource
import numpy as np
import scipy
import scipy.sparse as sp

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

sign=-1 if 'minus' in sys.argv else 1
if not __debug__: raise RuntimeError('enable assertions')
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
X, Yrow = np.array(pairs, dtype=np.int64).T


def act(a, b, c, d):
    x, y = a*X+c*Yrow, b*X+d*Yrow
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



import ctypes as ct
from math import comb
from functools import lru_cache
lines=[(1,0),(0,1),(1,1),(1,2)]
E=np.array([[x**i*y**(18-i)%3 for x,y in lines] for i in range(19)],dtype=np.int32)
idx=[0,1,2,18]
P=np.array([[0,0,-1,1],[1,0,-1,0],[0,2,2,0],[0,1,2,0]],dtype=np.int32)
P=P%3
assert np.array_equal(P@E[idx]%3,np.eye(4))
def proj(y):return (P@y.reshape(n,19,-1)[:,idx,:]).reshape(4*n,-1)%3
def emb(y):return (E@y.reshape(n,4,-1)).reshape(n*19,-1)%3
def polys(a,b,c,d):
 Q=np.zeros((19,19),dtype=np.int64)
 for i in range(19):
  for j in range(i+1):
   for k in range(19-i):
    Q[i,j+k]+=comb(i,j)*comb(18-i,k)*a**j*b**(i-j)*c**k*d**(18-i-k)%729
 return Q%729
def mats(p):
 if type(p)==tuple:return [p]
 return [(a,b,c,(p+b*c)//a) for a in range(1,p+1) for b in range(a) for c in range(p)
  if (p+b*c)%a==0 and (p+b*c)//a>c]
@lru_cache(None)
def op(p,red=True):
 A=0
 for t in mats(p):
  Q=polys(*t)
  if red:
   L=P@(Q@E)[idx]%3
   assert np.array_equal(E@L%3,Q@E%3)
   if p==3:assert np.array_equal(E@P@Q[idx]%3,Q%3)
   Q=L
  A=A+sp.kron(act(*t),sp.csr_matrix(Q),format='csr')
 A=A.tocsr();A.data=(A.data%(3 if red else 729)).astype(np.int32);A.eliminate_zeros()
 return A
s,r,j=(0,-1,1,0),(0,-1,1,-1),(-1,0,0,1)
def relations(red):
 S,R,J=[op(a,red) for a in [s,r,j]]
 I=sp.eye(S.shape[0],dtype=np.int32,format='csr')
 return sp.vstack([I+S,I-sign*J,I+R+R@R],format='csr')
def manin(M,rhs=None):
 piv={}
 aug=rhs is not None
 for i in range(M.shape[0]):
  sl=slice(M.indptr[i],M.indptr[i+1])
  v={k:int(a)%3 for k,a in zip(M.indices[sl],M.data[sl]) if a%3}
  if aug and rhs[i,0]%3:v[-1]=-int(rhs[i,0])%3
  while v:
   k=max(v);a=v.pop(k)
   assert k>=0,('inconsistent',i)
   if k not in piv:
    piv[k]={j:-a*b%3 for j,b in v.items()};break
   for j,b in piv[k].items():
    z=(v.get(j,0)+a*b)%3
    if z:v[j]=z
    else:v.pop(j,None)
 if aug:
  y=np.zeros((4*n+1,1),dtype=np.int32);y[-1]=1
  for i in range(4*n):
   if i in piv:y[i,0]=sum(a*int(y[k,0]) for k,a in piv[i].items())%3
  assert not ((M@y[:-1]-rhs)%3).any()
  return y[:-1]
 free=[];D=[];rr=[];cc=[];val=[]
 for i in range(4*n):
  if i not in piv:v={len(free):1};free.append(i)
  else:
   v={}
   for k,a in piv[i].items():
    for l,b in D[k].items():v[l]=(v.get(l,0)+a*b)%3
   v={l:b for l,b in v.items() if b}
  D.append(v)
  for l,b in v.items():rr.append(i);cc.append(l);val.append(b)
 B=sp.csr_matrix((val,(rr,cc)),shape=(4*n,len(free)),dtype=np.int32)
 assert not np.any((M@B).data%3)
 return np.array(free),B
M=relations(True)
free,B=manin(M);d=len(free)
print('manin',d,B.nnz,time.monotonic()-start)
A=((op(3)[free]@B).toarray()-np.eye(d,dtype=np.int32))%3
A=A.astype(np.int8);U=np.zeros_like(A);piv=np.zeros(d,np.int32)
lib=ct.CDLL('./elim.so')
rank=lib.elim(d,ct.c_void_p(A.ctypes.data),ct.c_void_p(U.ctypes.data),ct.c_void_p(piv.ctypes.data))
piv=piv[:rank];free3=np.setdiff1d(np.arange(d),piv)
print('T3',d,rank,time.monotonic()-start)
assert np.all(piv[1:]>piv[:-1]) and piv[-1]<d
assert np.array_equal(A[:,piv],np.eye(d,rank,dtype=np.int8))
ker3=np.zeros((d,len(free3)),dtype=np.int32);ker3[free3]=np.eye(len(free3),dtype=np.int32)
ker3[piv]=-A[:rank,free3].astype(np.int32)%3
V=B@ker3%3
assert not np.any((op(3)@V-V)%3)
print('valid',V.shape)
def kernel(A):
    # F3 RREF by panels of at most 64 rows. Each panel is fully reduced
    # internally before its pivot columns are cleared in the remaining rows.
    M = (A % 3).astype(np.int32)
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
    assert np.array_equal(M[:r, :r], np.eye(r, dtype=np.int32))
    assert not M[r:].any()
    Z = np.vstack((-M[:r, r:], np.eye(h-r, dtype=np.int32))) % 3
    Z = Z[cols.argsort()]
    assert not np.any(((A % 3)@Z) % 3)
    return Z



def app(p,v):
 y=np.zeros((n,19),dtype=np.int64)
 for t in mats(p):
  y+=act(*t)@v.reshape(n,19)@polys(*t).T
 return (y%729).reshape(-1,1).astype(np.int32)
def ops(v,a):
 uv=app(5,v)
 def eigen(p,i):return (app(p,v)-a[i,0]*v-a[i,1]*uv)%729
 return [eigen(3,0),(app(17,v)+((-17)**9%729)*v)%729,(app(5,uv)+(5**18%729)*v)%729,eigen(7,1),eigen(11,2)]
Y=V
for h in range(4):
 if h==0:W=(op(17)@Y+Y)%3
 if h==1:W=(op(5)@(op(5)@Y)+Y)%3
 if h==2:W=op(7)@Y%3
 if h==3:W=(op(11)@Y+2*Y)%3
 Y=(Y@kernel(W[free]))%3
 print('residual',Y.shape)
assert Y.shape[1]==2
t=Y[:,0:1];u=(op(5)@t)%3
assert kernel(np.hstack((t,u))).shape[1]==0
v=emb(t)
a=np.array([[1,0],[0,0],[-2,0]],dtype=np.int32)
def rel(v):
 return np.vstack([v+app(s,v),v-sign*app(j,v),v+app(r,v)+app(( -1,1,-1,0),v)])%729
def pr(y):
 return np.vstack([proj(z) for z in np.vsplit(y,3)])
for q in [3,9,27,81,243]:
 print('q',q,time.monotonic()-start)
 raw=ops(v,a)
 assert all(not np.any(z%q) for z in raw)
 defect=[z//q%3 for z in raw]
 err=rel(v)
 assert not (err%q).any()
 # Solve on the quotient by the 4-dimensional evaluation submodule first.
 w0=(defect[0]-emb(proj(defect[0])))%3
 w1=manin(M,-pr((err//q+rel(w0))%3)%3)
 wp=(w0+emb(w1))%3
 assert not ((rel(wp)+err//q)%3).any()
 rhs=[proj((x+y)%3) for x,y in zip(defect,ops(wp,a))]
 # Unknowns: ker3 coefficients, b3,c3,b7,c7,b11,c11,homogenizer
 size=V.shape[1]+7
 F=np.zeros((d,7),dtype=np.int32);F[:,0:1]=t[free];F[:,1:2]=u[free];F[:,6:7]=-rhs[0][free]
 G=U.astype(np.int32)@F%3
 particular=np.zeros_like(F)
 particular[piv]=G[:rank]
 Y=np.hstack((V,B@particular%3))
 Z=kernel(np.hstack((np.zeros((d-rank,V.shape[1]),dtype=np.int32),G[rank:])))
 assert not np.any((((op(3)[free]@Y-Y[free])@Z)-F@Z[-7:])%3)
 print('T3 affine',Z.shape)
 for h in range(4):
  yy=Y@Z%3
  if h==0:W=(op(17)@yy+yy)%3
  if h==1:W=(op(5)@(op(5)@yy)+yy)%3
  if h==2:W=op(7)@yy%3
  if h==3:W=(op(11)@yy+2*yy)%3
  W=W[free]+rhs[h+1][free]@Z[-1:]
  if h>=2:
   k=V.shape[1]+2*(h-1)
   W-=t[free]@Z[k:k+1]+u[free]@Z[k+1:k+2]
  Z=Z@kernel(W)%3
  print('other',h,Z.shape)
 print('digits',Z[-7:])
 assert Z.shape[1]==3 and Z[-1].any()
 z=Z[:,np.flatnonzero(Z[-1])[0]:][:,:1]
 z=z*z[-1,0]%3
 assert not np.any((Z[-7:-1]-z[-7:-1]@Z[-1:])%3)
 v+=q*((wp+emb(Y@z%3))%3)
 a+=q*z[-7:-1].reshape(3,2)
 print('eigen',a)
 assert not np.any(rel(v)%(q*3))
 assert all(not np.any(x%(3*q)) for x in ops(v,a))
assert a.tolist()==[[523,0],[0,621],[91,0]]
uv=app(5,v)
assert not rel(uv).any() and all(not x.any() for x in ops(uv,a))
print('PASS',a,time.monotonic()-start,resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)

