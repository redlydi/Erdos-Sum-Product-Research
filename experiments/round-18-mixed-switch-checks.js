/* node experiments/round-18-mixed-switch-checks.js
   Exact finite checks of hereditary incidence and mixed A x E degree identities.
   Zero use of external dependencies; not verification of Murphy's theorem or ES. */
'use strict';
let sets=0,cores=0,pairs=0,tuples=0,cs=0,grids=0;
function ck(b,msg){if(!b)throw Error(msg)}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function rat(a,b){let g=gcd(a,b);return[a/g,b/g].join('/')}
function add(m,k){m.set(k,1+(m.get(k)||0))}
for(let mask=1;mask<(1<<8);mask++){
 const A=Array.from({length:8},(_,j)=>j+1).filter(x=>mask&(1<<(x-1)));
 if(A.length<3)continue;
 sets++; let n=A.length,hi=new Map; for(let a of A)for(let b of A)add(hi,rat(b,a));
 for(let H1=1;H1<=n;H1++){
  let Q=[...hi].filter(([q,k])=>k>=H1).map(([q])=>q.split('/').map(Number));
  let E=A.filter(a=>Q.filter(([b,c])=>A.some(y=>y*c===a*b)).length*2*n>=Q.length*H1);
  ck(2*E.length>=H1,'core mass');cores++;
  let h=new Map,m=new Map,S=new Map;
  for(let a of E)for(let b of E)add(h,b-a);
  for(let a of A)for(let b of E){add(m,b-a);let o=a+b;if(!S.has(o))S.set(o,[]);S.get(o).push([a,b]);}
  for(let H2=1;H2<=E.length;H2++)for(let [t,k] of h){
   if(k<H2)continue;
   let B=Q.map(([b,c])=>E.filter(a=>E.includes(a+t)&&A.some(y=>y*c===a*b)).length);
   ck(B.reduce((a,b)=>a+b,0)*2*n>=Q.length*H1*H2,'affine double count');
   ck(B.filter(v=>4*n*v>=H1*H2).length*4*n*n>=Q.length*H1*H2,'rich lines');
   grids++;
  }
  for(let Hp=1;Hp<=E.length;Hp++){
   let U=[...m].filter(([t,k])=>k>=Hp).map(([t])=>t);
   let K=[...h.values()].filter(k=>2*n*k>=Hp*Hp).length;
   ck(U.length*Hp*Hp<=2*n*n*K,'mixed-to-internal energy');cs++;
  }
  for(let x of A){
   let du=new Map,dv=new Map,triples=[];
   for(let w of E){pairs++;let f=S.get(x+w);for(let [u,v] of f){add(du,u);add(dv,v);triples.push([w,u,v]);tuples++;}}
   for(let [u,k] of du)ck(k===h.get(u-x),'internal role degree');
   for(let [v,k] of dv)ck(k===m.get(v-x),'mixed role degree');
   for(let [a,b] of [[0,1],[0,2],[1,2]])ck(new Set(triples.map(t=>t[a]+','+t[b])).size===triples.length,'pair codegree');
  }
 }
}
console.log({sets,cores,pairs,tuples,cs,grids});
