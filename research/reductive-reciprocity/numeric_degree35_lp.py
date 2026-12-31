"""NUMERICAL companion (floats, not a proof): KKT system for the inert LP under the cube constraint.
Run: python3 -I numeric_degree35_lp.py"""
import math,sys
W=2*math.pi/3
def g2(ph): return 2*math.cos(ph),2*math.cos(2*ph+W)
def feats(a,b):
    y=1+a+b; e=1+y+a*b; return [1.0,y,y*y,e], y*e-y-e
def slack(lam,a,b):
    v,H=feats(a,b); return H-sum(l*x for l,x in zip(lam,v))
P2=(-2.0,2.0)
def F(u):
    l0,l1,l2,l3,p1,p3,m1,m2,m3=u; lam=[l0,l1,l2,l3]; h=1e-6
    s=lambda p: slack(lam,*g2(p))
    eqs=[s(p1),(s(p1+h)-s(p1-h))/(2*h),s(p3),(s(p3+h)-s(p3-h))/(2*h),slack(lam,*P2)]
    pts=[(g2(p1),m1),(P2,m2),(g2(p3),m3)]
    tgt=[1,0,1,0]
    for k in range(4): eqs.append(sum(m*feats(*ab)[0][k] for ab,m in pts)-tgt[k])
    return eqs
def solve(A,b):
    n=len(b); M=[row[:]+[b[i]] for i,row in enumerate(A)]
    for c in range(n):
        p=max(range(c,n),key=lambda r:abs(M[r][c])); M[c],M[p]=M[p],M[c]
        for r in range(n):
            if r!=c:
                f=M[r][c]/M[c][c]; M[r]=[x-f*y for x,y in zip(M[r],M[c])]
    return [M[i][n]/M[i][i] for i in range(n)]
# initial: from coarse LP; phi for (a,b)=(-0.7725,-0.533) and (-1.8417,-1.9397)
def findphi(a,b):
    best=min((abs(g2(t*2*math.pi/100000)[0]-a)+abs(g2(t*2*math.pi/100000)[1]-b),t*2*math.pi/100000) for t in range(100000)); return best[1]
u=[-0.808815,-0.474274,-0.492114,-0.387601,findphi(-0.7725,-0.5330),findphi(-1.84169,-1.93974),0.552,0.3729,0.0747]
for it in range(50):
    f=F(u); 
    J=[[ (F([x+(1e-7 if k==j else 0) for k,x in enumerate(u)])[i]-f[i])/1e-7 for j in range(9)] for i in range(9)]
    d=solve(J,[-x for x in f]); u=[x+y for x,y in zip(u,d)]
    if max(abs(x) for x in f)<1e-13: break
print("residual",max(abs(x) for x in F(u)))
print("lambda",u[:4],"value",u[0]+u[2]," F bound",1+2/3*(u[0]+u[2]))
print("points",g2(u[4]),g2(u[5]),"masses",u[6:])
# global check of slack on curves and positive branch
lam=u[:4]; mn=1e9
for k in range(200001):
    ph=math.pi*k/200000; a=2*math.cos(ph); mn=min(mn,slack(lam,a,a*a-2))
    ph2=2*math.pi*k/200000; mn=min(mn,slack(lam,*g2(ph2)))
for k in range(1,100000): a=2+k*0.001; mn=min(mn,slack(lam,a,a*a-2))
print("min slack on grid",mn)
