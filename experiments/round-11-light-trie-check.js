// node experiments/round-11-light-trie-check.js
// All matrix arithmetic for rank is integer fraction-free elimination (3 columns).
const vals=[1,2,3,4,5,6,8,10,12,15], pp=[2,3,5];
const orders=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
function vp(n,p){let k=0;while(n%p===0){k++;n/=p}return k}
function rank(rows){if(!rows.length)return 0;let a=rows.map(r=>r.map(BigInt)),i=0;
 for(let j=0;j<a[0].length&&i<a.length;j++){
  const k=a.findIndex((r,h)=>h>=i&&r[j]!==0n);if(k<0)continue;
  [a[i],a[k]]=[a[k],a[i]];
  for(let h=i+1;h<a.length;h++){const x=a[h][j],y=a[i][j]; for(let l=j+1;l<a[h].length;l++)a[h][l]=y*a[h][l]-x*a[i][l];a[h][j]=0n}
  i++;
 }return i}
let slices=0,points=0,rankMax=0;
for(let bits=1;bits<1<<vals.length;bits++) {
 let A=vals.filter((x,i)=>bits>>i&1);
 const fibers=new Map;
 for(let x of A)for(let y of A){let z=x*y;if(!fibers.has(z))fibers.set(z,[]);fibers.get(z).push(y)}
 for(let ord of orders){
  let vec=Object.fromEntries(A.map(y=>[y,ord.map(j=>vp(y,pp[j]))]));
  const prefix=(v,j)=>v.slice(0,j).join(',');const heavies=[];
  for(let j=0;j<3;j++){
   let ct=new Map,heavy=new Map;for(let y of A){let s=prefix(vec[y],j),k=vec[y][j];if(!ct.has(s))ct.set(s,new Map);let m=ct.get(s);m.set(k,1+(m.get(k)||0))}
   for(let [s,m] of ct){let ks=[...m.keys()].sort((a,b)=>m.get(b)-m.get(a)||a-b);heavy.set(s,ks[0])}heavies.push(heavy)
  }
  for(let y of A){let l=vec[y].filter((k,j)=>k!==heavies[j].get(prefix(vec[y],j))).length;if(2**l>A.length)throw Error('heavy')}
  for(let F of fibers.values())for(let mask=1;mask<(1<<F.length);mask++){
   let C=F.filter((y,h)=>mask>>h&1),base=vec[C[0]],pivs=[],r=0;
   for(let j=0;j<3;j++){let nr=rank(C.map(y=>vec[y].slice(0,j+1).map((w,k)=>w-base[k])));if(nr>r){r=nr;pivs.push(j)}}
   rankMax=Math.max(r,rankMax);slices++;
   for(let y of C){const tokens=new Map;for(let j of pivs){if(vec[y][j]!==heavies[j].get(prefix(vec[y],j)))tokens.set(j,vec[y][j])}
    let candidates=C;for(let j=0;j<3;j++){let w;
     if(!pivs.includes(j)){w=vec[candidates[0]][j];if(candidates.some(x=>vec[x][j]!==w))throw Error('nonpivot')}
     else w=tokens.has(j)?tokens.get(j):heavies[j].get(prefix(vec[candidates[0]],j));
     candidates=candidates.filter(x=>vec[x][j]===w);if(!candidates.length)throw Error('decoding')
    }
    if(candidates.length!==1||candidates[0]!==y)throw Error('identity');points++;
   }
  }
 }
}
console.log(JSON.stringify({A:2**vals.length-1,orders:orders.length,slices,points,rankMax}));