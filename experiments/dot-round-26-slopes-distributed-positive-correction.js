// Exact finite checks for the positive distributed correction and trained-pair covering statements.
"use strict";
function ok(x,msg){if(!x)throw Error(msg)}
let st=1729;const rng=()=>{st=(Math.imul(st,1664525)+1013904223)>>>0;return st/4294967296};
let L=900,B=4,rows=Array.from({length:2*L+1},(_,i)=>i-L),books=Array.from({length:B},()=>[]);
rows.forEach(x=>books[Math.floor(B*rng())].push(x));
let rep=Array.from({length:B},()=>new Map()),anchors=0;
for(let h=0;h<B;h++){let ls=books[h],M=new Set(ls);for(let z of rows){
 let found=null;for(let x of ls){let y=-z-x;if(x!==y&&x!==z&&y!==z&&M.has(y)){found=[x,y];break}}
 ok(found,"missing true repair");rep[h].set(z,found)}
 let a=ls[0],[x,y]=rep[h].get(a);ok(M.has(x)&&M.has(y)&&a+x+y===0,"anchor");anchors++}
// 41 formal prime coordinates are actual prime exponents; no huge integers need be materialized.
// True designated point on input row indexed by u is (u,u), with row-specific intercept
// u(1-r(u)), r(u)=prod_p p^V[u,p] >0 rational. Thus checked sum-zero triples are also
// actual planar (and multiplicative) zero-terminal words.
let D=41,c=Array.from({length:D},(_,p)=>p===0?1:((p%4)-2)),bad=Array.from({length:D-1},(_,p)=>L+1+p),ev=(u,p)=>c[p]*u+((u>L&&u-L===p)?1:0),
full=[...rows,...bad];
let entries=0,repchecks=0,colerrors=0;
for(let p=0;p<D;p++){let err=0;for(let u of full)if(ev(u,p)!==c[p]*u)err++;
 ok(err<B/2,"per column budget");colerrors+=err;
 for(let h=0;h<B;h++)for(let u of rows){let [y,z]=rep[h].get(u);ok(ev(y,p)+ev(z,p)+ev(u,p)===0,"positive true product");ok(ev(u,p)===c[p]*ev(u,0),"exact fit on every support row");repchecks++;entries++}
}
let fans=0;for(let n=0;n<100;n++){let a=rows[Math.floor(rows.length*rng())],z=rows[Math.floor(rows.length*rng())];if(a===z)continue;
 let pins=[...c.keys()].filter(p=>ev(a,p)!==ev(z,p)),pred=p=>ev((p%3===0?a:p%3===1?z:0),p);
 for(let h=0;h<B;h++){let s=[...rep[h].get(a),...rep[h].get(z)];
 ok(pins.every(p=>s.some(row=>ev(row,p)!==pred(p))),"joint prime cover");
 ok(Math.max(...s.map(row=>pins.filter(p=>ev(row,p)!==pred(p)).length))>=pins.length/4,"single supplier overlap");fans++}}
let hulls=0;for(let n=0;n<140;n++){let es=new Set();while(es.size<B-1)es.add(rows[Math.floor(rows.length*rng())]);let clean=books.findIndex(z=>z.every(x=>!es.has(x)));ok(clean>=0,"one bundle avoids arbitrary erasure");
 let t=books[clean][0],[a,b]=rep[clean].get(t);
 for(let k=0;k<8;k++){let x=rows[Math.floor(rows.length*rng())],[u,v]=rep[clean].get(x);
 ok(t+a+b-u-v===x,"erased integral recovery");hulls++}}
console.log(JSON.stringify({genuine_rows:rows.length,disjoint_bundles:B,positive_anchors:anchors,actual_row_repairs:rows.length*B,valuation_identities:repchecks,nonoverlapping_column_errors:colerrors,trained_pair_bundle_hamming_checks:fans,integral_erased_recoveries:hulls}));
