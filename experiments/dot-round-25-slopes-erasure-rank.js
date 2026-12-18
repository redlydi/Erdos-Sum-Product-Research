// Node.js. Rank-four local-vs-global checks with signed rearrangements and reused outside labels.
// Finite algebra diagnostic only, not a proof of the asymptotic threshold.
'use strict';
const check=(x,s)=>{if(!x)throw Error(s)};
const slopes=[2,3,7,11,13,17,19,23,29,31],p=8,H=2,n=slopes.length*H;
const signs=[1,1,1,1,-1,-1,-1,-1],base=Array.from({length:p},(_,i)=>i*H),row=x=>Math.floor(x/H);
const vec=w=>{let v=Array(n).fill(0);w.forEach((a,i)=>v[a]+=signs[i]);return v};
const C=vec(base);
let orders=0,perm=0,oneRow=0,four=0,reused=0,mixedSigns=0;
function masks(depth,inds,hi){
 if(depth===0){repl(0,inds,base.slice());return}
 for(let i=hi;i<=p-depth;i++)masks(depth-1,[...inds,i],i+1)
}
function repl(j,ix,w){
 if(j<ix.length){for(let a=0;a<n;a++){w[ix[j]]=a;repl(j+1,ix,w)}return}
 orders++;const U=vec(w),loc=C.map((v,k)=>v-U[k]),support=loc.map((v,k)=>v!==0?k:-1).filter(k=>k>=0);
 if(!support.length){perm++;return}
 const rs=new Set(support.map(row));if(rs.size===1){oneRow++;
  const r=row(support[0]),out=base.filter(a=>row(a)!==r);check(out.length>=p-1,'more than one source in disputed row');
  const inside=w.filter(a=>row(a)===r);check(inside.length===1,'unexpected single-row support');
  check(support.length===2,'one-row nontrivial adjustment is not an injective swap');return}
 let a=support[0],b=support.find(k=>row(k)!==row(a));
 const fresh=base.filter(v=>!loc[v]&&C[v]!==0);check(fresh.length>=p-2*ix.length,'too few independent global columns');
 const z=fresh[0],t=fresh.find(v=>row(v)!==row(z));check(t!==undefined,'no global pair');
 const det=loc[a]*loc[b]*(slopes[row(b)]-slopes[row(a)])*C[z]*C[t]*(slopes[row(t)]-slopes[row(z)]);
 check(det!==0,'rank-four witness failed');four++;
 if(ix.some(i=>base.some((v,j)=>!ix.includes(j)&&v===w[i])))reused++;
 if(ix.some(i=>signs[i]===1)&&ix.some(i=>signs[i]===-1))mixedSigns++;
}
for(let k=1;k<=3;k++)masks(k,[],0);
check(perm>0&&oneRow>0&&four>0&&reused>0&&mixedSigns>0,'vacuous');
console.log(JSON.stringify({orders,perm,oneRow,four,outsideLabelReuse:reused,mixedSignRankFour:mixedSigns}));