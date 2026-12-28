"""Depth 81, p=3. Python 3 standard library, assertions enabled."""
from itertools import product
from math import prod

def rank(A):
    B=[[x%3 for x in row] for row in A]
    r=0
    for j in range(len(B[0])):
        k=next((i for i in range(r,len(B)) if B[i][j]),None)
        if k is None:continue
        B[r],B[k]=B[k],B[r]
        for i in range(r+1,len(B)):
            c=B[i][j]*B[r][j]
            B[i]=[(a-c*b)%3 for a,b in zip(B[i],B[r])]
        r+=1
    return r

def mul(A,B):
    return [[sum(x*y for x,y in zip(r,c))%3 for c in zip(*B)] for r in A]

def signed(i,w):
    # first letter v in the quotient, followed by e and three pairs, last leg free
    return (1-w[0])*prod((int(a==b==0) if j<i else a-b)
                          for j,(a,b) in enumerate(zip(w[1:7:2],w[2:7:2])))

def check(indices):
    wds=list(product((0,1),repeat=8))
    C=[[signed(i,w)*int(w[7]==x) for i in indices for x in (0,1)] for w in wds]
    assert rank(C)==2*len(indices)
    # Every translation coefficient on these columns, including signs.
    for term in range(1,9):
        for w in wds:
            row=[0]*len(C[0])
            for u,col in zip(wds,C):
                if sum(u)-sum(w)==term and all(a<=b for a,b in zip(w,u)):
                    row=[a+b for a,b in zip(row,col)]
            assert row==([C[wds.index(w[:-1]+(0,))][j-1] if j%2 else 0
                          for j in range(len(row))] if term==1 and not w[7] else [0]*len(row))
    x=[(4**i-1)//3 for i in indices]
    G=[[sum(row[2*i+y]*a**j for i,a in enumerate(x))
        for j in range(4) for y in (0,1)] for row in C]
    assert rank(G)==rank([r[:6] for r in G])==6
    assert rank([r[0:6:2] for r in G])==3
    assert all((r[6+y]-r[2+y])%3==0 for r in G for y in (0,1))
    h=[(a**3-a)//3 for a in x]
    assert h==[0,0,40,3080]
    lifted=[[sum(r[2*i+y]*h[i] for i in range(4)) for y in (0,1)] for r in C]
    full=[r[:6]+t for r,t in zip(G,lifted)]
    assert rank(full)==8 and rank([r[::2] for r in full])==4
    R2=[[sum(r[2*i+y]*2**i for i in indices) for y in (0,1)] for r in C]
    assert rank([r[:2]+t for r,t in zip(G,R2)])==4
    print("x, h, first-three rank, augmented rank, point rank:",x,h,rank(G),rank(full),rank([r[::2] for r in full]))

def valuation(x):
    assert x
    r=0
    while x%3==0:x//=3;r+=1
    return r

def det(A):
    if not A:return 1
    return sum((-1)**i*c*det([row[:i]+row[i+1:] for row in A[1:]])
               for i,c in enumerate(A[0]))

def smith(A):
    from itertools import combinations
    w=[0]
    for s in range(1,5):
        minors=[det([[A[i][j] for j in cols] for i in rows])
                for rows in combinations(range(4),s) for cols in combinations(range(4),s)]
        w.append(min(valuation(x) for x in minors if x))
    return [y-x for x,y in zip(w,w[1:])]

if not __debug__:raise RuntimeError("Enable assertions")
for i in range(-120,121):
    delta=pow(4,i,81)-1
    assert (delta**3-9*delta)%81==0
check(range(4))
for t in (0,1):
    A=[[(4**i-t)**j for j in range(4)] for i in range(4)]
    assert smith(A)==[0,1,2,4]
    print("Smith orders for shift",t,smith(A))
# Exact matrix in the four orbit columns, obtained from the characteristic polynomial.
poly=[1]
for i in range(4):
    a=4**i-1
    poly=[u-a*v for u,v in zip([0]+poly,poly+[0])]
D=[[int(i==j+1) if j<3 else -poly[i] for j in range(4)] for i in range(4)]
for i,r in enumerate(A):
    assert [sum(a*b for a,b in zip(r,c)) for c in zip(*D)]==[(4**i-1)*a for a in r]
I=[[int(i==j) for j in range(4)] for i in range(4)]
F=[[(a+b)%3 for a,b in zip(r,s)] for r,s in zip(I,D)]
D2=mul(D,D); D3=mul(D2,D)
assert [rank(D),rank(D2),rank(D3),rank(mul(D3,D))]==[3,2,1,0]
F4=mul(mul(F,F),mul(F,F))
assert [[(a-b)%3 for a,b in zip(r,s)] for r,s in zip(F4,F)]==D3
assert D3[3][0]==1
print("F4, F256 on point columns:",F,F4,"OK")
