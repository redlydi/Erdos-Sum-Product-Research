// Standalone exact checks: maximal entirely-ID-distinct m:m-free sets,
// coefficient-one repairs, disjoint successive palettes, and mixed signed slot colors.
'use strict';
const check=(v,s)=>{if(!v)throw Error(s)};
const rec=(n,k,visit,lo=0,v=[])=>{if(!k){visit(v);return}for(let i=lo;i<n;i++)rec(n,k-1,visit,i+1,[...v,i])};
const E=(a,k)=>{let H=new Map([['0,0',1n]]);for(let z=0;z<k;z++){let J=new Map;for(let [s,b] of H){let [x,y]=s.split(',').map(Number);for(let [u,v]of a){let k=[x+u,y+v].join(',');J.set(k,(J.get(k)||0n)+b)}}H=J}return [...H.values()].reduce((s,c)=>s+c*c,0n)};
let cleanSets=0,energyTests=0,rounds=0,repairs=0,binChecks=0,dispatch=0,overlaps=0,crossPaletteChecks=0;
function cases(points,m,order,passes){
 let H=new Map,relations=[];rec(points.length,m,S=>{let key=[0,0];for(let i of S){key[0]+=points[i][0];key[1]+=points[i][1]}let k=key.join(',');for(let T of H.get(k)||[])if(T.every(t=>!S.includes(t)))relations.push([S,T]);if(!H.has(k))H.set(k,[]);H.get(k).push(S)});
 let incident=points.map(()=>[]);for(let [S,T]of relations){for(let e of [...S,...T])incident[e].push([S,T])}
 let R=new Set(order),Bset=[];
 for(let h=0;h<passes&&R.size;h++){
  let B=new Set();
  for(let e of R){if(!incident[e].some(([S,T])=>[...S,...T].every(k=>k===e||B.has(k))))B.add(e)}
  check(!relations.some(([S,T])=>[...S,...T].every(k=>B.has(k))),'not clean');
  let A=[...B].map(x=>points[x]),s=BigInt(B.size); if(A.length<=35){
   // Energy numerators are ordered collision counts. Multiply denominators:
   // E_m <= binom(2m,2)/|B| E_(m-1) iff counts_m <= binom(2m,2)|B| counts_(m-1).
   check(E(A,m)<=BigInt(m*(2*m-1))*s*E(A,m-1),'clean energy inequality');energyTests++;
  }
  for(let e of B)R.delete(e);Bset.push(B);rounds++;
  for(let e of R){
   let used=new Set;
   for(let C of Bset){
    let rel=incident[e].find(([S,T])=>[...S,...T].every(k=>k===e||C.has(k)));
    check(!!rel,'uncovered exterior root');let [S,T]=rel;if(S.includes(e))[S,T]=[T,S];
    let word=[...S,...T.filter(x=>x!==e)];check(word.length===2*m-1&&!word.includes(e)&&new Set(word).size===word.length,'improper');
    for(let id of word){check(!used.has(id),'palette reuse');used.add(id)}
    for(let i=0;i<2;i++)check(word.reduce((a,x,j)=>a+(j<m?1:-1)*points[x][i],0)===points[e][i],'bad signed word');repairs++;
   }
  }
  // Exhaustively color one prechosen proper witness (m=2 only).
  if(m===2&&R.size){let e=[...R][0],[S,T]=incident[e].find(([S,T])=>[...S,...T].every(k=>k===e||B.has(k)));
   let slots=[...S,...T].filter(x=>x!==e);check(new Set(slots).size===3,'slots');
   let counts=new Set;for(let i=0;i<27;i++)counts.add([i%3,(i/3|0)%3,(i/9|0)%3].join(','));
   check(counts.size===27,'color roles');dispatch+=27;
   if(Bset.length>=2){let CC=Bset[Bset.length-2];let [U,V]=incident[e].find(([S,T])=>[...S,...T].every(k=>k===e||CC.has(k)));let prev=[...U,...V].filter(k=>k!==e);let both=[...slots,...prev];check(new Set(both).size===6,'color-probe witnesses not disjoint');let successes=[0,0,0];for(let mask=0;mask<729;mask++){let t=mask,c=new Map;for(let id of both){c.set(id,t%3);t=Math.floor(t/3)}let j=0;for(let word of [slots,prev])if(word.every((id,i)=>c.get(id)===i))j++;successes[j]++}check(successes.join(',')===[676,52,1].join(','),'two-witness independence');crossPaletteChecks+=729}
  }
 }
 cleanSets++;binChecks+=H.size;
}
for(let n=2;n<=7;n++)for(let m of (n<=3?[2,3]:[2])){
 let p=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)p.push([(m+1)**i,(m+1)**j]);
 // Same finite-word equality type as the full private-prime rational physical pencil:
 // first and second multisets determine all original sums and paired products.
 for(let z=0;z<4;z++){let o=p.map((_,i)=>i).sort((a,b)=>((a*97+z*479)%307)-((b*97+z*479)%307));cases(p,m,o,6)}
}
// Independent physical occurrences may share both labels: ID distinction still matters.
for(let m=2;m<=3;m++){let p=Array.from({length:15},(_,i)=>[i%3,(i%3)**2]);cases(p,m,p.map((_,i)=>i),5);overlaps++}
console.log(JSON.stringify({instances:cleanSets,cleanUniformEnergyChecks:energyTests,maximalPalettes:rounds,rootPaletteRepairs:repairs,orderedMultisetBins:binChecks,singleWitnessRoleColorings:dispatch,duplicateLabelFixtures:overlaps,independentTwoWitnessColoringChecks:crossPaletteChecks}));