// Run with Node.js. Exact rational checks (not a proof of asymptotic AC).
"use strict";
const A=(x)=>x<0n?-x:x;
function gcd(a,b){a=A(a);b=A(b);while(b!==0n)[a,b]=[b,a%b];return a}
function Q(a,b=1n){if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
function minus(x,y){return Q(x[0]*y[1]-y[0]*x[1],x[1]*y[1])}
function absq(x){return [A(x[0]),x[1]]}
function cmp(x,y){let v=x[0]*y[1]-x[1]*y[0];return v<0n?-1:v>0n?1:0}
function mul(x,y){return Q(x[0]*y[0],x[1]*y[1])}
function val(x,p){if(!x[0])return Infinity;let n=A(x[0]),d=x[1],v=0;while(n%p===0n){n/=p;v++}while(d%p===0n){d/=p;v--}return v}
function lg(x){let [a,b]=absq(x);if(!a)throw Error("log 0");let v=a.toString(2).length-b.toString(2).length;
 if(v>=0?(a<b*(2n**BigInt(v))):(a*(2n**BigInt(-v))<b))v--;return v}
function ok(x){if(!x)throw Error("mismatch")}
const rows=[];for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=0;k<4;k++)rows.push(2n**BigInt(i)*3n**BigInt(j)*5n**BigInt(k));
const N=rows.length,H=N*N,T=2n*rows.reduce((a,b)=>a>b?a:b)*BigInt(H)+1n,B=7n;
let xs=new Set(),ys=new Set(),anchors=[];
for(let j=0;j<N;j++){const r=rows[j],t=T*B**BigInt(j+1),x0=BigInt(j*H);anchors.push(t);for(let k=1;k<=H;k++){
 let x=x0+BigInt(k),y=t+r*BigInt(k-1);ok(y-r*x===t-r*(x0+1n)); xs.add(x.toString());ys.add(y.toString())
}}
ok(xs.size===N*H&&ys.size===N*H);
let sums=new Set();for(let j=0;j<N;j++)for(let k=j;k<N;k++)for(let l=k;l<N;l++){let z=String(anchors[j]+anchors[k]+anchors[l]);ok(!sums.has(z));sums.add(z)}
let centers=[Q(-1n,9n),Q(1n,17n),Q(1n),Q(17n),Q(5n,2n),Q(65n,9n),Q(10000001n,125n),Q(10011n),Q(2n**70n+3n)];
let clipped=0,realPairs=0;let cells=new Map();
for(let s of rows){let r=Q(s); if(centers.some(b=>cmp(r,b)===0))continue;
 for(let p of [2n,3n,5n,7n,11n,17n]){
 let V=centers.map(b=>val(minus(r,b),p));let i=V.indexOf(Math.max(...V));for(let j=0;j<V.length;j++){ok(V[j]===Math.min(V[i],val(minus(centers[i],centers[j]),p)));clipped++}}
 let d=centers.map(b=>absq(minus(r,b)));let i=0;for(let j=1;j<d.length;j++)if(cmp(d[j],d[i])<0)i=j;
 let key=i+":"+lg(d[i]);if(!cells.has(key))cells.set(key,[]);cells.get(key).push(d)
}
for(let group of cells.values())for(let d of group)for(let f of group)for(let j=0;j<d.length;j++){ok(cmp(d[j],mul(Q(8n),f[j]))<=0);realPairs++}
console.log(JSON.stringify({physicalRows:N,physicalPoints:xs.size,distinctSecondCoordinates:ys.size,unorderedTripleAnchorSums:sums.size,padicClippingComparisons:clipped,realCellComparisons:realPairs,realCells:cells.size}));