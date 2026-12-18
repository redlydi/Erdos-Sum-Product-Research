// Run with Node.js. The finite checks exercise identities, not the asymptotic conjecture.
"use strict";
function ok(x){if(!x)throw Error("check failed")}
function add(a,b){return [a[0]+b[0],a[1]+b[1]]} function sub(a,b){return [a[0]-b[0],a[1]-b[1]]}
function mul(a,b){return [a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]]}
function same(a,b){return a[0]===b[0]&&a[1]===b[1]}
function xrat(a,b,c,d){return [mul(sub(a,b),sub(c,d)),mul(sub(a,c),sub(b,d))]}
const roots=[[1n,0n],[0n,1n],[-1n,0n],[0n,-1n]];
let twistTests=0,constantOnly=0;
for(let rs of [[1n,2n,3n,4n],[1n,3n,7n,13n],[2n,9n,14n,101n],[1n,5n,6n,30n]]){
let zz=rs.map(r=>[r,0n]),cr=xrat(...zz);
for(let f=0;f<256;f++){let v=f,ids=rs.map(()=>{let k=v%4;v=v>>2;return k}),t=zz.map((z,i)=>mul(z,roots[ids[i]])),z=xrat(...t),valid=same(mul(cr[0],z[1]),mul(cr[1],z[0]));
ok(valid===ids.every(x=>x===ids[0]));twistTests++;if(valid)constantOnly++}}
const R=[1,2,3,4,6,8,9,12];
function bits(v){let s=0;while(v){s++;v&=v-1}return s}
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
function val(n,p){let t=0;while(n%p===0){n/=p;t++}return t}
function lattice(v){const ws=v.filter(a=>a[0]||a[1]);if(!ws.length)return [0,"0"];let g=0;for(let i=0;i<ws.length;i++)for(let j=i+1;j<ws.length;j++)g=gcd(g,ws[i][0]*ws[j][1]-ws[i][1]*ws[j][0]);if(g)return[2,"2:"+g];let d=0;for(const w of ws)d=gcd(d,gcd(...w));let w=ws[0],n=gcd(...w),sign=w[0]<0||(w[0]===0&&w[1]<0)?-1:1;
return[1,"1:"+String(w.map(x=>x/n*sign))+":"+d]}
let quadruples=0,packets=0,perQuad=new Map();
for(let mask=0;mask<256;mask++)if(bits(mask)===4){
let xs=R.filter((_,i)=>mask&(1<<i)),poly=new Map();for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){let rem=[0,1,2,3].filter(k=>k!==i&&k!==j),z=xs[i]*xs[j],c=((i+j-1)%2?-1:1)*(xs[j]-xs[i])*(xs[rem[1]]-xs[rem[0]]);poly.set(z,(poly.get(z)||0)+c)}
let entries=[...poly].filter(v=>v[1]!==0);ok(entries.reduce((x,[z,c])=>x+z*c,0)===0);let minimal=[],gens=[];
for(let s=1;s<1<<entries.length;s++){if(minimal.some(v=>(v&s)===v))continue;
let z=entries.filter((_,i)=>s&(1<<i));if(z.reduce((x,[u,c])=>x+u*c,0)!==0)continue;
minimal.push(s);packets++;for(let j=1;j<z.length;j++)gens.push([val(z[j][0],2)-val(z[0][0],2),val(z[j][0],3)-val(z[0][0],3)])}
perQuad.set(mask,gens);quadruples++}
let profile=new Map(),erasures=0,stable=0;
for(let mask=0;mask<256;mask++){let gs=[];for(let [f,g] of perQuad)if((f&mask)===f)gs.push(...g);profile.set(mask,[gs,lattice(gs)])}
for(let [mask,[gs,pr]] of profile)for(let [f,[vs,pr2]] of profile)if((f&mask)===f){
ok(lattice(gs.concat(vs))[1]===pr[1]);erasures++;if(pr[1]===pr2[1])stable++}
let ps=[2,3,5,7],rs=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)rs.push(ps[i]*ps[j]);
let N=rs.length,V=Math.max(...rs),xx=[],yy=[],rr=[],X=new Set(),Y=new Set();for(let j=0;j<N;j++)for(let k=1;k<=N*N;k++){let x=j*N*N+k,y=j*(1+N**3*V)+rs[j]*x;xx.push(x);yy.push(y);rr.push(rs[j]);X.add(x);Y.add(y)}ok(X.size===N**3&&Y.size===N**3);
let counts=new Map();for(let i=0;i<xx.length;i++)for(let j=0;j<xx.length;j++){let k=[xx[i]+xx[j],yy[i]+yy[j],rr[i]*rr[j]].join(",");counts.set(k,(counts.get(k)||0)+1)}
let num=[...counts.values()].reduce((s,c)=>s+BigInt(c*c),0n),den=BigInt(xx.length)**4n;ok(num*BigInt(counts.size)>=den);
console.log(JSON.stringify({twistTests,constantOnly,quadruples,minimalNumericPackets:packets,integralErasureChecks:erasures,unchangedChecks:stable,fullRawLattice:profile.get(255)[1][1],physicalPoints:xx.length,orderedMixedPairs:xx.length**2,distinctMixedSums:counts.size}));