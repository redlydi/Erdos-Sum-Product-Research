// Exact-arithmetic checks for exterior frame examples; run with node.
'use strict';
const chk=(b,m)=>{if(!b)throw Error(m)};
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a};
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error('zero denominator');if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]};
const add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const sub=(a,b)=>q(a[0]*b[1]-a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>q(a[0]*b[1],a[1]*b[0]);
const scale=(a,b)=>mul(q(a),b), key=a=>a.join('/'), eq=(a,b)=>key(a)===key(b);
const area=(p,q_,r)=>sub(mul(sub(q_[0],p[0]),sub(r[1],p[1])),mul(sub(q_[1],p[1]),sub(r[0],p[0])));
const shift=([x,y])=>sub(y,x);
const shRatio=([x,y])=>div(x,sub(y,x));
let bicliques=0,gridEdges=0,quadruples=0,quotEdges=0,pairs=0,triples=0;
for(let n=2;n<=24;n++){
 const T=BigInt(100*n*n*n),ids=new Set,hs=new Set,cols=Array.from({length:n},()=>[]),rows=Array.from({length:n},()=>[]);
 for(let i=1n;i<=BigInt(n);i++)for(let j=1n;j<=BigInt(n);j++){
  const p=[q(2n*i*(T+j)),q((2n*i+1n)*(T+j+1n))];
  for(const z of p){chk(!ids.has(key(z)),'grid endpoint collision');ids.add(key(z))}
  hs.add(key(shift(p)));
  cols[Number(j)-1].push(p);rows[Number(i)-1].push(p);gridEdges++;
 }
 chk(hs.size===3*n-2,'grid shifts');
 for(const list of [...cols,...rows]){
  chk(new Set(list.map(p=>key(shRatio(p)))).size===n,'grid shape collapse');
  chk(new Set(list.map(p=>key(shift(p)))).size===n,'grid duplicated shift');
  for(const p of list)chk(!area(list[0],list[1],p)[0],'grid collinearity');
 }
 bicliques++;
}
const ids=new Set,hs=new Set;
for(let k=8;k<=135;k++){
 const t=2n**BigInt(k),z=q(2n,2n*t-5n),w=add(q(2),scale(3,div(z,q(2))));
 const ps=[[z,w],[scale(t,z),scale(2,w)],[scale(4,z),scale(3,w)],[scale(10n*t,z),scale(17,w)]];
 for(const p of ps){for(const x of p){chk(!ids.has(key(x)),'rank-one endpoints');ids.add(key(x))}
 let h=key(shift(p));chk(!hs.has(h),'rank-one shift collision');hs.add(h);quotEdges++}
 chk(new Set(ps.map(p=>key(shRatio(p)))).size===4,'rank-one duplicate shape');
 const cos=[1n,1n,1n,10n], upper=[1n,2n,3n,17n], ds=[0n,1n,4n,22n];
 for(let i=0;i<4;i++){const ratio=div(ps[i][0],scale(cos[i],z));
 chk(ratio[1]===1n && (ratio[0]&(ratio[0]-1n))===0n,'wrong erased coset');
 chk(eq(div(ps[i][1],w),q(upper[i])),'wrong upper ratio');
 chk(eq(sub(shift(ps[i]),shift(ps[0])),q(ds[i])),'wrong shift difference')}
 for(let a=0;a<4;a++)for(let b=0;b<4;b++)if(a!==b){
  const A=div(ps[b][0],ps[a][0]),B=div(ps[b][1],ps[a][1]),d=sub(shift(ps[b]),shift(ps[a]));
  chk(eq(div(sub(d,mul(sub(B,q(1)),shift(ps[a]))),sub(B,A)),ps[a][0]),'exact pair reconstruction');pairs++;
  for(let c=0;c<4;c++)if(c!==a&&c!==b){
   const C=div(ps[c][0],ps[a][0]),D=div(ps[c][1],ps[a][1]),e=sub(shift(ps[c]),shift(ps[a]));
   const u=sub(q(1),A),v=sub(B,q(1)),s=sub(q(1),C),l=sub(D,q(1));
   const det=sub(mul(u,l),mul(s,v));chk(det[0] && area(ps[a],ps[b],ps[c])[0],'rank-one triple degeneracy');
   chk(eq(div(sub(mul(d,l),mul(e,v)),det),ps[a][0]),'exact triple first endpoint');
   chk(eq(div(sub(mul(u,e),mul(s,d)),det),ps[a][1]),'exact triple second endpoint');triples++;
  }
 }quadruples++;
}
console.log(JSON.stringify({bicliques,gridEdges,quotientCenters:quadruples,quotientEdges:quotEdges,orderedPairReconstructions:pairs,orderedTripleReconstructions:triples}));
