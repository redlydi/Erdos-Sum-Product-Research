'use strict';
// node experiments/round-19-transfer-scale-checks.js
// Actual sums and true operand sets. Exact labels; floating point only for entropy.
const log=Math.log2;
const ok=(b,msg)=>{if(!b)throw Error(msg)};
const counts=xs=>{let m=new Map; for(let x of xs)m.set(x,1+(m.get(x)||0));return m};
const mode=m=>[...m].reduce((a,b)=>a[1]>=b[1]?a:b)[0];
const gb=(xs,name)=>{let r=new Map;for(let x of xs){let k=name(x); if(!r.has(k))r.set(k,[]);r.get(k).push(x)}return r};
function val(a,p){let k=0;while(a%p===0){a/=p;k++}return k}
function dig(a,p,i){return i<0?0:Math.floor(a/p**i)%p}
function pre(a,p,i){return i<=0?0:a%p**i}
let nodes=0,local=0,graphTests=0,realTests=0,gridSteps=0,crt=0;
function inspect(P,U,V,Xnext,Ynext,z){
 let classMap=gb(P,t=>z(...t));let mU=mode(counts(P.map(t=>U(t[0])))),mV=mode(counts(P.map(t=>V(t[1]))));
 for(let S of classMap.values()){
   let mapU=new Map,mapV=new Map,mm=new Set;
   for(let [x,y] of S){let u=U(x),v=V(y),ans=Xnext(x)+','+Ynext(y);for(let [map,l] of [[mapU,u],[mapV,v]]){ok(!map.has(l)||map.get(l)===ans,'one label did not suffice');map.set(l,ans)}if(u===mU&&v===mV)mm.add(ans);local++;}
   if(mm.size){ok(mm.size===1,'modal pair ambiguous');for(let [x,y] of S)if(U(x)===mU||V(y)===mV)ok(mm.has(Xnext(x)+','+Ynext(y)),'modal compatibility');}
 }
 nodes++;
}
function entropy(vals){let m=counts(vals),n=vals.length,h=0;for(let f of m.values())h+=f/n*log(n/f);return h}
function exercise(A,B,qs,pList){
 let P=A.flatMap(x=>B.map(y=>[x,y]));
 for(let [a,b] of qs){
  let Z=(x,y)=>b*x+a*y;
  for(let graphId=0;graphId<3;graphId++){
   let G=P.filter(([x,y])=>!graphId || ((x+2*y)%3===0)===(graphId===1)); if(!G.length)continue;
   let byPair=new Map(P.map(([x,y])=>[x+','+y,0]));let orient=new Map(P.map(([x,y])=>[x+','+y,0]));
   // Complete prefixes of earlier primes restored before next packet.
   let priorX=[],priorY=[];let eps=.18;
   for(let l=0;l<pList.length;l++){
    let p=pList[l], k=val(a,p)-val(b,p),I=l+1<pList.length?1:6,J=l+1<pList.length?2:6,m=Math.min(I,J+k);
    let hx=x=>priorX.map(f=>f(x)).join(':');let hy=y=>priorY.map(f=>f(y)).join(':');
    function step(i,j,which){
     let partition=gb(P,([x,y])=>[hx(x),hy(y),pre(x,p,i),pre(y,p,j)].join('/'));
     for(let group of partition.values()){
      let u=x=>dig(x,p,i),v=y=>dig(y,p,j);let mx=counts(group.map(([x])=>u(x))),my=counts(group.map(([,y])=>v(y))),u0=mode(mx),v0=mode(my),T=group.length,s=1-mx.get(u0)/T,t=1-my.get(v0)/T;
      if(which===0)inspect(group,u,v,u,v,Z);
      let compatible=new Set(group.filter(([x,y])=>u(x)===u0&&v(y)===v0).map(([x,y])=>Z(x,y)));
      for(let [x,y] of group){let key=x+','+y,U=u(x),V=v(y),I=U!==u0,J=V!==v0,c=0,o=0;
       if(which===1)c=log(T/mx.get(U));else if(which===2)c=log(T/my.get(V));else if(s>eps)c=log(T/my.get(V));else if(t>eps)c=log(T/mx.get(U));else if(I&&J)c=-log(s*t)+log(s*T/mx.get(U));else {c=-log(1-s*t);if(!compatible.has(Z(x,y)))o=1;}
       byPair.set(key,byPair.get(key)+c+o); orient.set(key,orient.get(key)+o);
      }
     }
    }
    for(let i=Math.min(0,k);i<m;i++)step(i,i-k,0);
    for(let i=m;i<I;i++)step(i,J,1);
    for(let j=m-k;j<J;j++)step(I,j,2);
    priorX.push(x=>pre(x,p,I));priorY.push(y=>pre(y,p,J));crt++;
   }
   for(let o of orient.values())ok(o<=log(A.length*B.length)/log(1/eps)+1e-8,'pathwise orientation');
   let cost=G.reduce((s,[x,y])=>s+byPair.get(x+','+y),0)/G.length;
   ok(cost+1e-8>=log(G.length)-entropy(G.map(([x,y])=>Z(x,y))),'graph code too cheap');
   graphTests++;
  }
 }
}
for(let mask=0;mask<128;mask+=3){let A=Array.from({length:7},(_,i)=>i+1).filter(x=>mask&(1<<(x-1)));if(A.length<3)continue;
 let B=[1,3,4,7,9],qs=[[1,1],[9,4],[12,7],[5,18],[16,3]];exercise(A,B,qs,[2,3]);exercise(A,B,qs,[3,2]);
}
{ // Integer radix fixture with actual gaps between distinct coarse cells.
 let L=64,A=[0,5,21].flatMap(a=>[0,8,20].flatMap(b=>[0,7,23].map(c=>1+a*L*L+b*L+c)));let P=A.flatMap(x=>A.map(y=>[x,y]));
 let cell=(x,j)=>Math.floor(x*L**j);
 for(let j=-4;j<=0;j++)for(let x of A)for(let y of A)if(cell(x,j)!==cell(y,j))ok(Math.abs(x-y)>L**(-j-1),'grid gap');
 for(let [a,b] of [[1,1],[2,1],[65,1],[1,127],[7,4],[4095,3],[1,512]]){let k=Math.floor(Math.log(a/b)/Math.log(L)+1e-12);for(let j=-6;j<=0;j++){let C=gb(P,([x,y])=>cell(x,j)+','+cell(y,j+k));for(let G of C.values()){inspect(G,x=>cell(x,j+4),y=>cell(y,j+k+4),x=>cell(x,j+1),y=>cell(y,j+k+1),(x,y)=>b*x+a*y);realTests+=G.length;}gridSteps++;}}
}
console.log(JSON.stringify({nodes,local,graphTests,crt,gridSteps,realTests}));
