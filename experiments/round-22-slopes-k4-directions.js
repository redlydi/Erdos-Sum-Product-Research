// Exact finite checks of the K4 cubic direction relation.
// No asymptotic or unrestricted Slopes claim follows from these checks.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function Q(a,b=1n){if(!b)throw Error('zero denom');if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]}
function sub(a,b){return Q(a[0]*b[1]-b[0]*a[1],a[1]*b[1])}
function mul(a,b){return Q(a[0]*b[0],a[1]*b[1])}
function diff3(a,b,c){return mul(mul(a,b),c)}
function cubic(a,b,c,d,e,f){return sub(diff3(sub(b,f),sub(a,d),sub(c,e)),diff3(sub(c,f),sub(a,e),sub(b,d)))}
let tests=0;
for(let y0=-2;y0<=2;y0++)for(let y1=-2;y1<=2;y1++)
for(let y2=-2;y2<=2;y2++)for(let y3=-2;y3<=2;y3++){
  const ys=[y0,y1,y2,y3].map(BigInt),xs=[0n,1n,3n,7n];
  const r=(i,j)=>Q(ys[j]-ys[i],xs[j]-xs[i]);
  if(cubic(r(0,1),r(0,2),r(0,3),r(1,2),r(1,3),r(2,3))[0]!==0n)throw Error('K4 identity');
  tests++;
}
let zeros=0,N=7;
for(let a=1;a<=N;a++)for(let b=1;b<=N;b++)for(let c=1;c<=N;c++)
for(let d=1;d<=N;d++)for(let e=1;e<=N;e++)for(let f=1;f<=N;f++){
  if((b-f)*(a-d)*(c-e)-(c-f)*(a-e)*(b-d)===0)zeros++;
}
if(zeros>3*N**5)throw Error('grid bound');
console.log({exactK4Checks:tests,gridSize:N**6,cubicZeros:zeros,gridBound:3*N**5});
