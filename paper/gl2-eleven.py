"""Eleven-leg nonpoint maps, exact arithmetic, Python 3 stdlib."""
from itertools import product
from math import prod

def rank(A):
    B=[[x%3 for x in row] for row in A]
    i=0
    for j in range(len(B[0])):
        k=next((k for k in range(i,len(B)) if B[k][j]),None)
        if k is None:continue
        B[k],B[i]=B[i],B[k]
        for k in range(i+1,len(B)):
            t=B[k][j]*B[i][j]
            B[k]=[(x-t*y)%3 for x,y in zip(B[k],B[i])]
        i+=1
    return i

def mm(A,B):
    return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]
def red(A):return [[a%3 for a in row] for row in A]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def power(A,j):
    R=eye(len(A))
    for _ in range(j):R=mm(A,R)
    return R
def sub(A,B):return [[x-y for x,y in zip(a,b)] for a,b in zip(A,B)]

# 0=e, 1=v. f0,f1,f2 carry W, f3 carries only v, sent to all-e.
words=list(product((0,1),repeat=11))
def coeff(w,i,letter):
    if i==3:return int(letter==1 and sum(w)==0)
    return int(w[-1]==letter)*prod(int(a==b==0) if r<2*i else a-b
                         for r,(a,b) in enumerate(zip(w[:10:2],w[1:10:2])))
D=[[coeff(w,i,l) for i in range(4) for l in range(2)] for w in words]
assert rank(D)==7
assert all(row[6]==0 for row in D)
# Check all translation coefficients over the integers by signed expansions.
for i in range(4):
    for l in range(2):
        out={}
        for w,row in zip(words,D):
            c=row[2*i+l]
            if not c:continue
            for u in product(*(range(x+1) for x in w)):
                j=sum(w)-sum(u)
                out[j,u]=out.get((j,u),0)+c
        for w,row in zip(words,D):
            for j in range(12):
                assert out.get((j,w),0)==(row[2*i+l-j] if j<=l else 0)
        for w,row in zip(words,D):
            if row[2*i+l]:assert 11-sum(w)==5+1-l+2*i

x=[0,1,5,21]
h=[(a**3-a)//3 for a in x]
assert h==[0,0,40,3080]
M=[[1,a,a*a,b] for a,b in zip(x,h)]
assert rank(M)==4
# Ambient Y images killed from the 243 corner. Rank 6, plus rank 3
# in the three sources (the killed K in each), exhausts the kernel.
G=mm([r[1::2] for r in D],M)
P=[r[0:6:2]+s[:3] for r,s in zip(D,G)]
assert rank(P)==6 and rank([r+[s[3]] for r,s in zip(P,G)])==7
assert all((a**4-a*a)%3==0 for a in x)
# Integer matrix of Delta on the four columns p Delta^j f.
poly=[1]
for a in x:poly=[z-3*a*t for z,t in zip([0]+poly,poly+[0])]
N=[[int(i==j+1) if j<3 else -poly[i] for j in range(4)] for i in range(4)]
F=[[int(i==j)+N[i][j] for j in range(4)] for i in range(4)]
B=[[3*(3*a)**j for j in range(4)] for a in x]
assert mm(B,F)==[[4**i*t for t in r] for i,r in enumerate(B)]
assert all(t%243==0 for row in mm(B,power(N,4)) for t in row)
assert [rank(power(N,j)) for j in range(1,5)]==[3,2,1,0]
diff=red(sub(power(F,8),power(F,2)))
assert diff==[[2*int(i==3 and j==0) for j in range(4)] for i in range(4)]
assert 256-4==9*28
# Annihilator on all integrally lifted weights 1..6 relative to H.
g=[1]
for i in range(1,7):
    g=[(v-2**i*u)%3 for v,u in zip([0]+g,g+[0])]
assert g==[2,0,0,0,0,0,1]
print("Signed ambient rank:",rank(D),"terminal test:",rank(P),"to",7)
print("F4",red(power(F,2)),"F256",red(power(F,8)),"difference",diff)
print("OK")

# Uniform comparison for a generator Q of 1+p Z_p.
for p,k,Q in [(3,1,4),(3,2,4),(3,3,4),(5,2,16),(7,2,64)]:
    r=p**(k-1)
    mod=p**(k+1)
    logs={pow(Q,j,mod):j for j in range(p*r)}
    assert len(logs)==p*r
    for q in range(1,mod):
        if q%p==0:continue
        t=logs[pow(q,p-1,mod)]
        for u in range(1,p):
            q1=q+u*p**k
            t1=logs[pow(q1,p-1,mod)]
            assert (t1-t)%r==0 and (t1-t)%(p*r)!=0
    assert 2*(p-1)*r-1 < 2*(p-1)*r
print("Uniform marked separation on the shortened leg count: OK.")

for k in range(2,9):
    r=2**(k-2)
    mod=2**(k+2)
    logs={pow(9,j,mod):j for j in range(2*r)}
    assert len(logs)==2*r
    for q in range(1,2**(k+1),2):
        t=logs[pow(q,2,mod)]
        t1=logs[pow(q+2**k,2,mod)]
        assert (t1-t)%r==0 and (t1-t)%(2*r)!=0
print("Uniform binary marked separation with one fewer leg: OK.")
