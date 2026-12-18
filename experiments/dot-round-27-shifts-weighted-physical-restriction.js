// Exact elementary checks for Section 2 in dot-round-27-shifts-weighted-physical-restriction.md.
// Run with node; no dependencies. This is not a numerical test of truncated Vojta or (U).
"use strict";
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a>=0n?a:-a}
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error('0 denominator');if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]), div=(a,b)=>q(a[0]*b[1],a[1]*b[0]), add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]), eq=(a,b)=>a[0]===b[0]&&a[1]===b[1], one=q(1);
const key=a=>a[0]+'/'+a[1];
function chk(p,msg){if(!p)throw Error(msg)}
let count={checked:0,rejected:0,walks:0,groups:0,boundaryCollisions:0};
for(let signedH of [1,-1]){
 let h=q(signedH),c=[2,3,5,7,11,13,17,19].map(x=>q(x)); // names 0..3 left, 4..7 right
 let adj=c.map(()=>[]),endpointSet=new Set,edges=[];
 for(let i=0;i<4;i++)for(let j=4;j<8;j++)for(let rep=0;rep<2;rep++){
  let id=edges.length,x=q(11+4*id),y=add(x,h);
  chk(!endpointSet.has(key(x))&&!endpointSet.has(key(y))&&!eq(x,y),'endpoints');endpointSet.add(key(x));endpointSet.add(key(y));
  let e={id,i,j,u:div(x,c[i]),v:div(y,c[j])};edges.push(e);adj[i].push(e);adj[j].push(e);
 }
 for(let start of [0,2,4,6]){
  let full=new Set, pairs=new Map, L=4;
  function next(cur,terms,ids){
    if(ids.length===L){
     let D=div(c[cur],h),C=div(c[start],h),a=div(terms[0],C),f=terms.slice(1);
     chk(eq(terms.reduce(add,q(0)),D),'expanded final');
     let t=terms.map(z=>div(z,D)),name=[cur,...t.map(key)].join(',');
     chk(!full.has(name),'injectivity per boundary');full.add(name);
     let v,old,at=start;
     for(let i=0;i<L;i++){let sig=q(at<4?1:-1);
      let u=i===0?mul(sig,div(a,f[0])):mul(div(sig,old),mul(v,div(f[i-1],f[i])));
      let out=adj[at].filter(e=>eq(at<4?e.u:e.v,u));chk(out.length===1&&out[0].id===ids[i],'walk recovery');
      let e=out[0];v=at<4?e.v:e.u;at=at<4?e.j:e.i;old=sig;
     }
     chk(at===cur,'terminal name');count.walks++;return;
    }
    let fails=0;
    for(let edge of adj[cur]){
     let forward=cur<4,u=forward?edge.u:edge.v,v=forward?edge.v:edge.u,sgn=q(forward?1:-1);
     let A=div(u,v),newT=[...terms.map(z=>mul(z,A)),div(sgn,v)],nxt=forward?edge.j:edge.i;
     let partial=[q(0)],bad=false;
     for(let val of newT){let extended=partial.map(z=>add(z,val));if(extended.some(z=>z[0]===0n)){bad=true;break}partial.push(...extended)}
     count.checked++;if(bad){fails++;count.rejected++;continue}
     chk(eq(newT.reduce(add,q(0)),div(c[nxt],h)),'step identity');
     if(ids.length===1){ // verify coordinatewise 2:2 product terminals map to unit-tuple products
       let path=[edges[ids[0]],edge],k0=nxt;
       if(!pairs.has(k0))pairs.set(k0,[]);
       pairs.get(k0).push([path.flatMap(e=>[e.u,e.v]),newT.map(z=>div(z,div(c[nxt],h)))]);
     }
     next(nxt,newT,[...ids,edge.id]);
    }
    chk(fails<=2**terms.length,'forbidden local edge count');
  }
  next(start,[div(c[start],h)],[]);
  for(let P of pairs.values()){
    let table=new Map;count.groups++;
    for(let [a,x] of P)for(let [b,y] of P){
     let k=a.map((z,i)=>key(mul(z,b[i]))).join(','), t=x.map((z,i)=>key(mul(z,y[i]))).join(',');
     if(table.has(k)){chk(table.get(k)===t,'equal path products did not map to equal terms');count.boundaryCollisions++}else table.set(k,t);
    }
  }
 }
}
console.log(JSON.stringify(count));