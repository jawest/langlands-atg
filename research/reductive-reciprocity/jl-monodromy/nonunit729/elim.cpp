// GF(3) augmented row reduction. Pair of disjoint bit masks for +1 and -1.
#include <vector>
#include <cstdint>
#include <algorithm>
using namespace std;
using u=uint64_t;
extern "C" int elim(int n, int8_t *a,int8_t *b, int *pv){
 int m=(2*n+63)/64;
 vector<u> buf(2*m*n);
 vector<u*> row(n);
 for(int i=0;i<n;i++){
  row[i]=buf.data()+2*m*i;
  for(int j=0;j<n;j++) if(a[i*n+j]) row[i][2*(j/64)+(a[i*n+j]-1)]|=u(1)<<(j%64);
  row[i][2*((n+i)/64)]|=u(1)<<((n+i)%64);
 }
 int r=0;
 for(int j=0;j<n;j++){
  int k=2*(j/64), h=j%64;
  int t=r;
  while(t<n && !(((row[t][k]|row[t][k+1])>>h)&1))t++;
  if(t==n)continue;
  swap(row[r],row[t]);u *p=row[r];pv[r]=j;
  if((p[k+1]>>h)&1) for(int l=k;l<2*m;l+=2)swap(p[l],p[l+1]);
  for(int i=0;i<n;i++){
   u *q=row[i];if(i==r || !(((q[k]|q[k+1])>>h)&1))continue;
   int s=(q[k]>>h)&1;
   for(int l=k;l<2*m;l+=2){
    u x=q[l],y=q[l+1],z=~(x|y),a=p[l+s],b=p[l+1-s],c=~(a|b);
    q[l]=(x&c)|(z&a)|(y&b);q[l+1]=(y&c)|(z&b)|(x&a);
   }
  }
  r++;
 }
 for(int i=0;i<n;i++)for(int j=0;j<2*n;j++){
  int k=2*(j/64),h=j%64;
  (j<n?a:b)[i*n+j%n]=((row[i][k]>>h)&1)+2*((row[i][k+1]>>h)&1);
 }
 return r;
}
