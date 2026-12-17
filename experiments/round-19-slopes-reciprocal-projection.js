// Exact checks for high-arity reciprocal physical conflicts and projection counts.
// Run with node; no dependencies, no floating-point rational identities.
'use strict';
function check(ok,msg) {if(!ok) throw Error(msg);}
function gcd(a,b){while(b){let c=a%b;a=b;b=c}return a<0n?-a:a}
function F(n,d=1n){n=BigInt(n);d=BigInt(d);check(d!==0n,'denominator');if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]}
function mul([a,b],[c,d]){return F(a*c,b*d)}
function div(x,[a,b]){return mul(x,F(b,a))}
function sub([a,b],[c,d]){return F(a*d-b*c,b*d)}
const key=([a,b])=>a+'/'+b;
function primes(k){let out=[];for(let n=2;out.length<k;n++){if(out.every(p=>n%p))out.push(n)}return out}
const stats={fixtures:0,sourceWords:0,actualPointsChecked:0,conflictIdentities:0,exactEvaluations:0,projectionPairs:0,multiplicitySquareSum:0,maxMultiplicity:0,richLevels:0};
for (const [G,R,H] of [[2,5,7],[3,12,11],[5,26,13],[7,32,15]]){
 const P=primes(1+11*G+R),lam=P[0],Z=P.slice(1+11*G),prefix=[];
 const C=2000000000;
 const xs=new Set(),ys=new Set();
 function pt(x,y){check(x>0&&y>0&&!xs.has(x)&&!ys.has(y),'physical coordinate collision');xs.add(x);ys.add(y);stats.actualPointsChecked++;return [x,y]}
 for(let j=0;j<G;j++){
  const ns=P.slice(1+11*j,12+11*j),pos=ns.slice(0,6),neg=ns.slice(6);
  let num=F(lam);for(const n of neg) num=mul(num,F(n));for(const n of pos) num=div(num,F(n));
  const names=[...ns.map(n=>F(n)),num],sg=[1,1,1,1,1,1,-1,-1,-1,-1,-1,1],off=10000*(j+1);
  let x=0,y=0,prod=F(1);const pts=[];
  for(let k=0;k<11;k++){let a=pt(C/2+off+k+1,C/2+2*off+(k+1)**2);pts.push(a);x+=sg[k]*a[0];y+=sg[k]*a[1]}
  pts.push(pt(C-x,C-y));x+=pts[11][0];y+=pts[11][1];
  for(let k=0;k<12;k++) prod=sg[k]>0?mul(prod,names[k]):div(prod,names[k]);
  check(x===C&&y===C&&key(prod)===key(F(lam)),'signed prefix aggregate');
  prefix.push({names,sg});stats.sourceWords++;
 }
 const names=new Set(prefix.flatMap(p=>p.names.map(key)));check(names.size===12*G,'distinct slope names');
 for(const p of prefix) for(const n of p.names)check(!names.has(key(div(F(lam),n))),'no source reciprocal');
 const mu=new Map(),lines=[];
 for(let i=0;i<R;i++){
  const z=Z[i],r=F(z),u=div(F(lam),r),off=(i+1)*1000000;
  let vs=[],ws=[];for(let a=0;a<H;a++){
   vs.push(pt(C/2-off+a,C/2-off+z*a));ws.push(pt(C/2+off+z*a,C/2+off+lam*a));
  }
  for(const [x,y] of ws)lines.push([z,y+vs[0][1]-z*(x+vs[0][0])]);
  const seen=new Set();for(const [x,y] of vs)for(const [X,Y] of ws){
    let k=(x+X)+','+(y+Y);check(!seen.has(k),'one sum per row pair');seen.add(k);mu.set(k,1+(mu.get(k)||0));stats.projectionPairs++;
  }
  for(const p of prefix){check(vs[0][0]+ws[0][0]===C&&vs[0][1]+ws[0][1]===C&&key(mul(r,u))===key(F(lam)),'endpoint identity');stats.conflictIdentities++;}
 }
 check(new Set(lines.map(L=>L.join(','))).size===R*H,'distinct projection lines');
 check(mu.get(C+','+C)===R,'common rich sum');
 for(const [k,v] of mu){const [x,y]=k.split(',').map(Number);
   check(v<=R&&lines.filter(([r,b])=>y===r*x+b).length>=v,'true incidence count');stats.multiplicitySquareSum+=v*v;stats.maxMultiplicity=Math.max(v,stats.maxMultiplicity);
 }
 for(let q=2;q<=R;q++){const P=[...mu.values()].filter(v=>v>=q).length,M=R*H;check(P*q**3<=200*(M*M+M*q*q),'rich point bound');stats.richLevels++}
 const samples=[-3,-5,-11],vectors=new Set();
 for(const {names,sg} of prefix){
  let base=null;for(const z of Z){
   const r=F(z),u=div(F(lam),r);
   function defect(t){let n=F(1);for(let i=0;i<12;i++){const f=sub(t,names[i]);n=sg[i]>0?mul(n,f):div(n,f)}return div(n,mul(sub(t,r),sub(t,u)))}
   const v=samples.map(v=>{let t=F(v);stats.exactEvaluations+=2;return key(div(defect(t),defect(div(F(lam),t))))}).join(';');
   if(base===null)base=v;else check(base===v,'jets constant on row pairs in one prefix');
  }check(!vectors.has(base),'different prefix images on samples');vectors.add(base);
 }
 stats.fixtures++;
}
console.log(JSON.stringify(stats));
