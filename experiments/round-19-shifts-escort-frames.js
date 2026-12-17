// Exact finite checks. No external dependencies. Run with node.
'use strict';
const ck=(b,s)=>{if(!b)throw Error(s)};
const fact=n=>n<2?1:fact(n-1)*n;
const multi=(n,m)=>{let o=[];function go(v,s){if(v.length===n-1){let a=[...v,s];o.push({a,k:a.join(','),w:fact(m)/a.reduce((p,i)=>p*fact(i),1)});return}for(let i=0;i<=s;i++)go([...v,i],s-i)}go([],m);return o};
const up=(a,i)=>a.map((x,j)=>x+(i===j)).join(',');
let grids=0,bins=0,steps=0,gradientChecks=0,frameLists=0,wordChecks=0;
for(let n=2;n<=4;n++)for(let m=1;m<=3;m++){
 // Complete physical small pencil fixture of XVIII:
 // x=2(i+1)(T+j+1), y=(2(i+1)+1)(T+j+2).
 // With pairwise distinct private covering primes on ALL names,
 // equality of two same-length full words iff their left and right multisets agree:
 // necessity by private valuations, sufficiency by the two products and the shift sum.
 let T=100*n**3,raw=new Set(),sh=new Set(),shape=(i,j)=>{let x=2*(i+1)*(T+j+1),y=(2*(i+1)+1)*(T+j+2);return [x,y-x]};
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){let x=2*(i+1)*(T+j+1),y=(2*(i+1)+1)*(T+j+2);ck(!raw.has(x)&&!raw.has(y)&&x!==y,'endpoints');raw.add(x);raw.add(y);sh.add(y-x)}
 ck(sh.size===3*n-2,'shifts');function distinct(ls){for(let i=0;i<ls.length;i++)for(let j=0;j<i;j++)ck(ls[i][0]*ls[j][1]!==ls[j][0]*ls[i][1],'repeated shape')}for(let i=0;i<n;i++)distinct(Array.from({length:n},(_,j)=>shape(i,j)));for(let j=0;j<n;j++)distinct(Array.from({length:n},(_,i)=>shape(i,j)));
 let S=multi(n,m),U=multi(n,m-1),state=(l,r)=>l+';'+r,terms=(a)=>a.flatMap(l=>a.map(r=>({l,r,k:state(l.k,r.k),w:l.w*r.w}))),
   st=terms(S),su=terms(U),I=new Map(st.map(t=>[t.k,t.w])),Em=st.reduce((s,t)=>s+t.w*t.w,0),Eu=su.reduce((s,t)=>s+t.w*t.w,0);
 let ell=[],levels=new Set;
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){let D=0;
  for(let t of su){let k=state(up(t.l.a,i),up(t.r.a,j)),v=I.get(k);ck(v,'lost projected state');D+=t.w*v;
   // P_height integer-scaled by Em*Eu, and similarly Q. These products are exactly representable here.
   let h=Math.min(t.w*t.w*Em,v*v*Eu);levels.add(h);
   ell.push({L:i+':'+t.k,R:j+':'+k,i,j,e:i*n+j,h})
  }
  ck(D*n*n===Em,'KKT and one-letter escort equality');gradientChecks++;
 }
 let integ=0n,hom0=0n,prev=0;
 for(let h of [...levels].sort((a,b)=>a-b)){
  const edges=ell.filter(e=>e.h>=h),L=new Map,R=new Map;
  for(let e of edges){if(!L.has(e.L))L.set(e.L,[]);if(!R.has(e.R))R.set(e.R,[]);L.get(e.L).push(e);R.get(e.R).push(e)}
  let hom=0,cert=new Set;
  for(let [root,rr] of R){ck(rr.length<=m,'terminal tag budget');
   for(let c of rr){let lc=L.get(c.L);hom+=rr.length**2*lc.length;
    for(let a of rr)for(let b of rr)for(let d of lc){
     if(new Set([a.L,b.L,c.L]).size!==3||d.R===root||new Set([a.e,b.e,c.e,d.e]).size!==4)continue;
     // Distinct i at fixed j and distinct j at fixed i imply different raw shapes.
     cert.add([a.L,b.L,d.R].join('|'));
    }
   }
  }
  let upper=n*Array.from(R.values()).reduce((s,a)=>s+a.length**3,0);
  ck(cert.size<=hom && hom<=upper,'joint tree upper');
  integ+=BigInt(cert.size)*BigInt(h-prev);hom0+=BigInt(hom)*BigInt(h-prev);prev=h;frameLists+=cert.size;steps++;
 }
 ck(integ<=hom0 && hom0<=BigInt(n*n*m**3)*BigInt(Em)*BigInt(Eu),'integrated right-root frame upper');
 // Check the whole-word-bin disjointness second moment by exhaustive ordered physical words for n<=3, m<=2.
 if(n<=3&&m<=2){let all=[];
  function rec(w,l,r){if(w.length===m){all.push({key:state(l,r),s:new Set(w)});return}for(let i=0;i<n;i++)for(let j=0;j<n;j++){let ll=[...l],rr=[...r];ll[i]++;rr[j]++;rec([...w,i*n+j],ll,rr)}}
  rec([],Array(n).fill(0),Array(n).fill(0));let hit=0,agree=0;
  for(let a of all)for(let b of all)if(a.key===b.key){agree++;if([...a.s].some(i=>b.s.has(i)))hit++}
  ck(agree===Em,'ordered words equality');
  // p=1/n², γ=Em/(Eu*n^4). Then hit ≤m²*n²*Eu .
  ck(hit<=m*m*n*n*Eu,'conflict probability');wordChecks+=agree;
 }
 grids++;bins+=st.length;
}
const cancel=(w,g)=>[w,w+g].map(z=>(z%3+3)%3);ck(cancel(2,1)[1]===0&&cancel(2,1)[0]!==0,'must charge predecessor');
// Exact nonuniform example: raw weights (1,u,1) on 0,1,2 with u in (0,1),
// u³−3u²+6u−3=0. D0=3+3u², D1=6u+u³, D2=D0.
// Reduce integer coefficient gradients modulo that cubic, without choosing a floating root.
const red=a=>{a=[...a];for(let i=a.length-1;i>=3;i--){let x=a[i];a[i-1]+=3*x;a[i-2]-=6*x;a[i-3]+=3*x}return a.slice(0,3).join(',')};
ck(red([3,0,3,0])===red([0,6,0,1]),'nonuniform optimizer'); // derivative of the cubic is 3[(u−1)^2+1]>0.
console.log(JSON.stringify({physicalGrids:grids,terminalBins:bins,nonemptyLevels:steps,exactKKTChecks:gradientChecks,jointOrderedExteriorListsAcrossLevels:frameLists,fullWordCollisionChecks:wordChecks,nonuniformOptimizer:true}));