// Exact bounded diagnostics. Run: node experiments/dot-round-25-slopes-valuation-fans-and-packed-rays.js
// Toy parameters check identities, not the asymptotic large-m constants.
"use strict";
function ok(x,msg){if(!x)throw Error(msg)}
const abs=x=>x<0n?-x:x;
function gcd(a,b){while(b)[a,b]=[b,a%b];return abs(a)}
function inv(a,m){let x=1n,y=0n,b=m;while(b){let q=a/b;[a,b]=[b,a%b];[x,y]=[y,x-q*y]}ok(a===1n,"inverse");return (x%m+m)%m}
function vp(x,p){let e=0;while(x%p===0n){x/=p;e++}return e}
function choose(a,k,l=0){if(!k)return [[]];let z=[];for(let i=l;i<=a.length-k;i++)for(let v of choose(a,k-1,i+1))z.push([a[i],...v]);return z}
function repeated(a,k,l=0,sum=0n,out=[]){if(!k){out.push(sum);return out}for(let i=l;i<a.length;i++)repeated(a,k-1,i,sum+a[i],out);return out}
function powmod(x,n,p){let y=1n;while(n-- >0)y=y*x%p;return y}
let q=7,m=6,b=2,w=3,T=BigInt(4*m*q+1),d=4;
let fac=2n*3n*5n*11n*13n*17n*19n*23n,mod=fac,Q0=0n,markers=[29n,31n,37n,41n];
for(let i=1;i<=d;i++){let p=markers[i-1],s=p*p,req=(p-1n)*inv(BigInt(i),s)%s;
 let h=((req-Q0)*inv(mod%s,s)%s+s)%s;Q0+=mod*h;mod*=s;}
const Q=Q0+mod*10n**20n;
let coeff=[],E=[];for(let z=0;z<q;z++){let cc=[];for(let j=0;j<b;j++){let v=0n;for(let h=0;h<w;h++)v+=T**BigInt(h)*powmod(BigInt(z),j*w+h+1,BigInt(q));cc.push(v)}coeff.push(cc);E.push(cc[0]+cc[1]*Q)}
let sums=repeated(E,m);ok(new Set(sums).size===sums.length,"packed B_m");
let gen=Array.from({length:d},(_,i)=>1n+Q*BigInt(i+1));
for(let i=0;i<d;i++){ok(vp(gen[i],markers[i])===1,"marker");for(let j=0;j<i;j++)ok(gcd(gen[i],gen[j])===1n,"coprime")}
let targets=[];for(let eps of [0,1])for(let J of choose([0,1,2,3],2))targets.push({r:(eps?3n:1n)*gen[J[0]]*gen[J[1]],eps,J});
let allR=[1n,2n,3n,...gen,...targets.map(t=>t.r)],global=allR.reduce((a,x)=>gcd(a,x-allR[0]),0n);
let rays=0;for(let eps of [0,1]){let list=targets.filter(t=>t.eps===eps);let qt=list.reduce((a,x)=>gcd(a,x.r-list[0].r),0n)/global;
 for(let p of [5n,11n,13n,17n,19n,23n]){ok(qt%p===0n&&global%p!==0n,"intrinsic ray");
 for(let x of list)for(let y of targets.filter(t=>t.eps!==eps)){ok((x.r-y.r)%p!==0n,"shallower witness");rays++}}}
function signed(u,v){let a=[];for(let P of choose([...E.keys()],u))for(let V of choose([...E.keys()].filter(j=>!P.includes(j)),v)){let c=[0n,0n];for(let j of P)for(let h=0;h<b;h++)c[h]+=coeff[j][h];for(let j of V)for(let h=0;h<b;h++)c[h]-=coeff[j][h];a.push(c)}
 ok(new Set(a.map(x=>''+(x[0]+Q*x[1]))).size===a.length,"signed index uniqueness");return a}
let checked=0;const evalp=a=>a.reduceRight((f,e)=>f*Q+e,0n);
for(let eps of [0,1]){let pins=2+eps,u2=2,v2=2,u1=m-pins-u2,v1=m-1-v2,A=signed(u1,v1),B=signed(u2,v2);
 let [i,j]=[1n,2n],hh=eps?3n:1n,rc=[hh,hh*(i+j),hh*i*j],r=evalp(rc);
 for(let u of A)for(let v of B){let a=[u[0]+v[0],u[1]+v[1]],y=[u[0]+2n*v[0],u[1]+2n*v[1]],z=[y[0],y[1],0n,0n];
 for(let h=0;h<3;h++)for(let j=0;j<2;j++)z[h+j]-=rc[h]*a[j];ok(evalp(z)===evalp(y)-r*evalp(a),"coefficient intercept");checked++}}
let rr=[1,2,3,4,6,9,12,18],pp=[2,3];
const val=(r,p)=>{let e=0;while(r%p===0){r/=p;e++}return e};
let triangular=0,large=0;for(let M of [0,2,3,4])for(let s of [1,2,3])for(let k of [1,2,3])for(let idx=0;idx<rr.length;idx++){
 let R=[...rr.keys()],prev=[],sib=[],sel=[];let digit=(i,p)=>M?val(rr[i],p)%M:val(rr[i],p);
 while(R.length>s&&sib.length<k){let p=pp.find(t=>new Set(R.map(i=>digit(i,t))).size>1);if(!p)break;
 let vals=[...new Set(R.map(i=>digit(i,p)))],a=vals.map(v=>R.filter(i=>digit(i,p)===v)).sort((u,v)=>v.length-u.length),
 c=a.find(c=>c.includes(idx));if(c!==a[0]){sib.push(a[0]);sel.push(p)}prev.push(p);R=c}
 if(R.length>s){large++;for(let j=0;j<sib.length;j++){ok(sib[j].length>=R.length,"sibling mass");for(let x of sib[j]){
  ok(!R.includes(x)&&digit(x,sel[j])!==digit(idx,sel[j]),"new pivot");for(let h=0;h<j;h++)ok(digit(x,sel[h])===digit(idx,sel[h]),"triangular");triangular++}}}}
let pts=[];rr.forEach((r,i)=>{for(let x of [1,2,4])pts.push({r,i,x,y:x*r})});
let masks=0;function ledger(mask,first){let tab=new Map;for(let x of pts)for(let y of pts){if(!(mask&(1<<x.i))||(!first&&!(mask&(1<<y.i))))continue;
 let a=[x.r*y.r,x.x+y.x,x.y+y.y].join(",");tab.set(a,(tab.get(a)||0n)+1n)}return tab}
let nmask=(1<<rr.length)-1,base=ledger(nmask,false);const dot=(a,b)=>{let z=0n;for(let [k,u] of a)z+=u*(b.get(k)||0n);return z};
let total=dot(base,base);for(let mask=0;mask<=nmask;mask++){let sub=ledger(mask,false),one=ledger(mask,true);ok(dot(one,base)**4n<=dot(sub,sub)*total**3n,"true collision Holder");masks++}
console.log(JSON.stringify({distinct_packed_m_sums:sums.length,intrinsic_depth_witnesses:rays,exact_coefficient_intercepts:checked,large_terminal_tests:large,triangular_sibling_rows:triangular,true_posterior_Holder_masks:masks,true_mixed_collisions:total.toString()}));
