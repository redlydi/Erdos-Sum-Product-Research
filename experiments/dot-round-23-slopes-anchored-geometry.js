// Run with Node.js. Finite exact diagnostics, not a proof of unrestricted Slopes.
'use strict';
function check(ok,msg){if(!ok)throw new Error(msg)}
function gcd(x,y){return y?gcd(y,x%y):x}
function rat(n,d=1n){if(n<0n||d<=0n)throw Error('positive rationals expected');let g=gcd(n,d);return [n/g,d/g]}
function mul([x,y],[z,w]){return rat(x*z,y*w)}
function key([x,y]){return x+'/'+y}
function polynomial(xs,ys,a) {
 const [x,y,z]=xs,[p,q,r]=ys, coeff=new Map();
 function add(sign,factors) {
  function go(j,v,s){if(j===4){const k=key(v);coeff.set(k,(coeff.get(k)||0)+s);return}
   go(j+1,mul(v,factors[j][0]),s);go(j+1,mul(v,factors[j][1]),-s)}
  go(0,rat(1n),sign)
 }
 add(1,[[x,y],[z,a],[p,r],[q,a]]);add(-1,[[x,z],[y,a],[p,q],[r,a]]);
 let n=0n,d=1n,norm=0;
 for(const [k,c] of coeff){if(!c)continue;const [v,w]=k.split('/').map(BigInt);n=n*w+BigInt(c)*v*d;d*=w;norm+=Math.abs(c)}
 check(n===0n&&norm<=32,'nonzero value or coefficient norm too large');return norm!==0
}
let cases=0,triples=0,nonformal=0,exceptional=0;
for(const a of [1n,2n]) {
 const cols=[];for(let u=1n;u<=5n;u++)for(let v=1n;v<=5n;v++)if(u!==v){
  let ys=[];for(let x=1n;x<=7n;x++)ys.push(rat(a*(x+v),x+u));cols.push({u,v,ys})}
 for(let i=0;i<cols.length;i++)for(let j=i;j<cols.length;j++){
  const c=cols[i],d=cols[j],ex=i===j||(c.u===d.v&&c.v===d.u);let found=false;
  for(let p=0;p<7;p++)for(let q=p+1;q<7;q++)for(let r=q+1;r<7;r++){
   const ix=[p,q,r],w=polynomial(ix.map(k=>c.ys[k]),ix.map(k=>d.ys[k]),rat(a));if(w){nonformal++;found=true}triples++}
  check(found===!ex,'seven-input separation failure');cases++;if(ex)exceptional++
 }
}
// An actual two-row planar equimass contour with g>32, checked by simultaneous deletion.
const g=67,a=1,b=g,dirs=[g**2,g**3],X=[];
for(let n=0;n<3**4;n++){let v=0,t=n;for(let k=0;k<4;k++){v+=(t%3)*g**k;t=Math.floor(t/3)}X.push(v)}
const P=[];for(const u of X)for(const v of X)P.push([u+v,a*u+b*v]);
check(new Set(P.map(z=>z.join(','))).size===X.length**2,'not an injective source sum');
const classes=dirs.map(r=>{let M=new Map();for(let j=0;j<P.length;j++){
 const t=P[j][1]-r*P[j][0];check(Number.isSafeInteger(t),'inexact projection');if(!M.has(t))M.set(t,[]);M.get(t).push(j)}return M});
const live=new Set(P.keys());let steps=0;
for(;;){let hit=false;for(const M of classes)for(const c of M.values()){
 const s=c.filter(x=>live.has(x));if(s.length===1){live.delete(s[0]);steps++;hit=true}}
 if(!hit)break}
check(live.size>0,'empty contour');let mins=classes.map(M=>Math.min(...Array.from(M.values(),c=>c.filter(x=>live.has(x)).length).filter(x=>x)));
check(Math.min(...mins)>=2,'bad permanent core');
console.log(JSON.stringify({columnPairs:cases,exceptional,triples,nonformal,sourceGrid:P.length,permanentContour:live.size,removed:steps,minimumLineDegrees:mins}));