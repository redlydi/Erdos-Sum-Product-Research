// Exact finite target rays and supplier lists; a valid full canonical bank is filled below.
// Node >=18, no dependencies.
const ok=(b,s)=>{if(!b)throw Error(s)};
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){const c=a%b;a=b;b=c}return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),sub=(a,b)=>Q(a[0]*b[1]-a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],skey=a=>a[0]+"/"+a[1];
const C=10n**35n,T={x:Q(C),y:Q(C),r:Q(1000)};
const rows=new Map(),X=new Set(),Y=new Set(),book=[],fans=[[],[]],targets=[[],[]];
const mk=(r,x,y)=>({r:Q(...r),x:Q(x),y:Q(y)});
function register(z){const R=skey(z.r),b=sub(z.y,mul(z.r,z.x));
 if(!rows.has(R))rows.set(R,{r:z.r,b,pts:[]});
 const rr=rows.get(R);ok(eq(rr.b,b),"line");ok(!X.has(skey(z.x))&&!Y.has(skey(z.y)),"global coordinates");
 X.add(skey(z.x));Y.add(skey(z.y));rr.pts.push(z);return z}
function bookadd(z){register(z);book.push(z);return book.length-1}
const primes=[[11,13,17,19],[23,29,31,37]];
for(let t=0;t<2;t++){const r=BigInt(2+t),A={r:Q(1000n,r**3n),x:Q(10n**BigInt(25+t)),y:Q(7n*10n**BigInt(25+t))};
 const a=bookadd(A);
 for(let i=0;i<4;i++){const p=BigInt(primes[t][i]),U=10n**BigInt(2+4*(4*t+i));
 // U uses distinct exponent blocks; choose C larger than last generated label as needed (positivity of positions not required).
 const l=bookadd(mk([p],r*U,p*r*U)),h=bookadd(mk([r*r,p],p*U,r*r*U)),u=(p+r)*U;
 const z=register({r:Q(r),x:sub(sub(T.x,A.x),Q(u)),y:sub(sub(T.y,A.y),Q(r*u))});
 fans[t].push([a,l,h]);targets[t].push(z);
 }}
const N=rows.size,H=N*N;
let counter=1n;for(const row of rows.values()){while(row.pts.length<H){const x=Q(-counter++),y=add(mul(row.r,x),row.b);
 if(X.has(skey(x))||Y.has(skey(y)))continue;register({r:row.r,x,y})}}
const points=[...rows.values()].flatMap(r=>r.pts);
ok(points.length===N**3&&X.size===N**3&&Y.size===N**3,"full canonical");
const proj=(z,s)=>[z.r,sub(z.y,mul(s,z.x))],lg=v=>v.map(skey).join("|");
function agg(ix){return ix.reduce((a,i)=>({x:add(a.x,book[i].x),y:add(a.y,book[i].y),r:mul(a.r,book[i].r)}),{r:Q(1),x:Q(0),y:Q(0)})}
function comb(n,k,lo=0){if(!k)return [[]];let v=[];for(let i=lo;i+k<=n;i++)for(let tail of comb(n,k-1,i+1))v.push([i,...tail]);return v}
let checks=0,allRels=new Set(),maxLists=[];
for(let t=0;t<2;t++){const s=Q(2+t),ps=points.filter(z=>!eq(s,z.r));
 ok(new Set(ps.map(z=>lg(proj(z,s)))).size===ps.length,"projection injectivity");
 const lists=[0,1,2,3].map(k=>{let M=new Map();for(let I of comb(book.length,k)){
  let key=lg(proj(agg(I),s));if(!M.has(key))M.set(key,[]);M.get(key).push(I.join(","))}
 return M});
 maxLists.push(lists.map(M=>Math.max(...[...M.values()].map(l=>l.length))));
 for(let i=0;i<4;i++){let I=fans[t][i],z=targets[t][i],B=agg(I);
 ok(eq(mul(B.r,z.r),T.r)&&eq(add(z.x,B.x),T.x)&&eq(add(z.y,B.y),T.y),"true repair");
 for(let mask=0;mask<8;mask++){const kept=I.filter((_,k)=>mask>>k&1),lost=I.filter((_,k)=>!(mask>>k&1)),A=agg(kept);
 const residual=[div(div(T.r,z.r),A.r),sub(sub(sub(T.y,mul(s,T.x)),sub(z.y,mul(s,z.x))),sub(A.y,mul(s,A.x)))];
 ok(lists[lost.length].get(lg(residual)).includes(lost.join(",")),"erasure list");checks++}
 for(let j=0;j<4;j++)if(i!==j){let J=fans[t][j],a=agg(I),b=agg(J),dx=sub(a.x,b.x),dy=sub(a.y,b.y);
 const v=book.map((_,k)=>Number(I.includes(k))-Number(J.includes(k))).join(",");
 ok(eq(a.r,b.r)&&dx[0]!==0n&&eq(dy,mul(s,dx))&&!allRels.has(v),"separated true relation");
 allRels.add(v)}}
 }
console.log({N,H,physicalRecords:points.length,bundle:book.length,sameTerminalRepairs:8,
 erasureListChecks:checks,distinctNeutralDirectionRelations:allRels.size,maxLists});
