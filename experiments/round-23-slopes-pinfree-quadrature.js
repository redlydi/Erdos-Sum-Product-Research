// Round XXIII: exact true-terminal, prefix curvature and positive-circuit checks.
// node experiments/round-23-slopes-pinfree-quadrature.js
"use strict";
function ok(x,msg){if(!x)throw Error(msg)}
function gcd(a,b){while(b){let u=a%b;a=b;b=u}return a}
function pt(x,y,n,d=1){let g=gcd(n,d);return [x,y,n/g,d/g]}
function add(a,b){return pt(a[0]+b[0],a[1]+b[1],a[2]*b[2],a[3]*b[3])}
function minus(a,b){return pt(a[0]-b[0],a[1]-b[1],a[2]*b[3],a[3]*b[2])}
const key=a=>a.join(","),parse=s=>s.split(",").map(Number),inc=(a,k,w)=>a.set(k,(a.get(k)||0n)+w);
let S=[];for(let [i,r] of [1,2,3,4,6,8].entries())for(let j of [0,1])S.push(pt(10*i+j,100*i+r*j,r));
let p=[new Map([[key(pt(0,0,1)),1n]])];for(let h=1;h<=4;h++){let q=new Map;for(let [s,n] of p[h-1])for(let x of S)inc(q,key(add(parse(s),x)),n);p.push(q)}
let E=p.map(q=>[...q.values()].reduce((a,c)=>a+c*c,0n)),q=new Map;
for(let [s,n] of p[3])for(let x of S)inc(q,key(minus(parse(s),x)),n);
let pre=0n;for(let [s,n] of p[2])pre+=n*(q.get(s)||0n);
ok(pre===E[3],"prefix posterior normalization");ok([...q.values()].reduce((a,n)=>a+n*n,0n)===E[4],"curvature q norm");
for(let k of [1,2]){let pairs=new Map;
 for(let [i,a] of S.entries())for(let [j,b] of S.entries())for(let c of S){let z=key(add(add(a,b),c)),tag=k===1?String(i):i+";"+j;inc(pairs,z+"|"+tag,1n)}
 let match=[...pairs.values()].reduce((s,c)=>s+c*c,0n);
 ok(match===BigInt(S.length)**BigInt(k)*E[3-k],"matched physical coordinates "+k)}
// Full original Q=N² rich rows, with every distinguished abscissa and ordinate
// globally different, and two completely disjoint books for a single t and all s_i.
let targets=[30,40,50],sets=[
 {T:[1,2,117],P:[[3,87],[4,76],[5,65]]},
 {T:[6,7,107],P:[[8,82],[9,71],[10,60]]}];
let exps=[...targets,...sets.flatMap(s=>[...s.T,...s.P.flat()])],N=exps.length,Q=N*N;
ok(new Set(exps).size===N,"row distinguishability");
let XX=new Set,YY=new Set;
for(let [i,e] of exps.entries()){let x0=BigInt(e),y0=2n*x0,r=2n**x0,D=10n**BigInt(50*(i+1));for(let j=0;j<Q;j++){
 let x=x0+D*BigInt(j),y=y0+r*D*BigInt(j);
 ok(!XX.has(x)&&!YY.has(y),"rich record uniqueness");XX.add(x);YY.add(y)}}
function sum(e){return [e.reduce((a,x)=>a+BigInt(x),0n),e.reduce((a,x)=>a+2n*BigInt(x),0n),e.reduce((a,x)=>a*(2n**BigInt(x)),1n)]}
let t=sum(targets);for(let {T,P} of sets){ok(String(sum(T))===String(t),"positive aggregate");
 for(let i=0;i<3;i++)ok(String(sum(P[i]))===String(sum(targets.filter((_,j)=>i!==j))),"true puncture");
 ok(String(sum(T.concat(T)))===String(sum(P.flat())),"positive bounded circuit")}
console.log("PASS: E3 numerator="+E[3]+", E4 numerator="+E[4]+", exact 1- and 2-slot overlap; "+N+
 " rich rows, "+(N*Q)+" points, two disjoint simultaneous positive terminal/puncture circuits.");
