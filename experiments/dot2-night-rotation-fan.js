// Run with Node. Exact arithmetic: matrix entries are at most 4,
// the 4x4 cofactor terms at most 4! * 4^4, and every subsequent
// integer in the calculation stays below 2^53.
const add=(a,b)=>a.map((x,i)=>x+b[i]), sc=(a,k)=>a.map(x=>x*k);
const C=([a,b,c,d])=>[b,-a-b,d,-c-d], es=[[2,-1],[-1,2],[-1,-1]];
const rays=es.flatMap(x=>es.map(y=>[...x,...y])), edges=[];
for(let i=0;i<9;i++)for(let j=0;j<i;j++)
  if(i%3===j%3 || Math.floor(i/3)===Math.floor(j/3))edges.push([rays[j],rays[i]]);
const det=a=>{
  const n=a.length;if(n===0)return 1;if(n===1)return a[0][0];
  if(n===2)return a[0][0]*a[1][1]-a[0][1]*a[1][0];
  let t=0;for(let j=0;j<n;j++)if(a[0][j])
    t+=(-1)**j*a[0][j]*det(a.slice(1).map(row=>row.filter((_,k)=>k!==j)));
  return t;
};
const subsets=n=>Array.from({length:1<<n},(_,s)=>Array.from({length:n},(_,i)=>i).filter(i=>(s>>i)&1));
const cs=subsets(6).filter(s=>s.length>=1&&s.length<=5), rs=subsets(4);
const g=(x,y)=>y?g(y,x%y):x;
const primitive=v=>{const d=v.reduce((z,x)=>g(z,Math.abs(x)),0);return d?v.map(x=>x/d):null;};
const mul3=([A,B,C,D])=>{const a=D+A+2*B-C,b=3*(B-C)-2*a,c=3*A+a+b,d=3*B-a;return[a,b,c,d];};
const det2=([a,b,c,d])=>a*d-b*c;
const inv=vs=>{
  for(let i=0;i<vs.length;i++){
    if(det2(vs[i]))return true;
    for(let j=0;j<i;j++)if(det2(add(vs[i],vs[j])))return true;
  }
  return false;
};
const cones=new Map(), formCounts={}, allM=new Set();let nonempty=0,invert=0,maxProj=0;
for(const a of edges)for(const b of edges)for(const c of edges){
  const cols=[...a.map(C),...b.map(x=>sc(add(x,C(x)),-1)),...c], pro=[],proN=[];
  for(const ids of cs){
    const k=ids.length;let z=null;
    for(const rows of rs){
      if(rows.length!==k-1)continue;
      const sub=rows.map(i=>ids.map(j=>cols[j][i]));
      const v=ids.map((_,j)=>(-1)**j*det(sub.map(row=>row.filter((_,s)=>s!==j))));
      if(v.every(x=>x===0))continue;
      if(v.every(x=>x>0)||v.every(x=>x<0)){
        const vv=v[0]>0?v:v.map(x=>-x);
        if(cols[0].every((_,i)=>ids.reduce((sum,j,k)=>sum+cols[j][i]*vv[k],0)===0))z=vv;
      }
      break;
    }
    if(!z)continue;
    const orig=[...a,...b,...c], sum=ids.reduce((v,j,k)=>add(v,sc(orig[j],z[k])),[0,0,0,0]);
    const f0=ids.reduce((v,j,k)=>j<2?add(v,sc(orig[j],z[k])):v,[0,0,0,0]);
    pro.push(primitive(mul3(sum))??[0,0,0,0]);
    proN.push(primitive(mul3(add(sc(f0,3),sc(sum,-1))))??[0,0,0,0]);
  }
  if(pro.length)nonempty++;
  if(!(inv(pro)&&inv(proN)))continue;
  invert++;
  const p=[...new Map(pro.filter(x=>x.some(Boolean)).map(x=>[x.join(","),x])).values()]
    .sort((a,b)=>a.join(",").localeCompare(b.join(",")));
  maxProj=Math.max(maxProj,p.length);
  cones.set(p.map(x=>x.join(",")).join(";"),p);
}
for(const p of cones.values()){
  if(p.length===1){
    const d=det2(p[0]);if(Math.abs(d)!==1)throw Error("unexpected singleton ray");
    formCounts["single"+d]=(formCounts["single"+d]??0)+1;
    allM.add(p[0].join(","));
  }else if(p.length===2){
    const [a,b]=p;let h=0;
    for(let i=0;i<4;i++)for(let j=0;j<i;j++)h=g(h,Math.abs(a[i]*b[j]-a[j]*b[i]));
    const A=det2(a), C0=det2(b), B=det2(add(a,b))-A-C0;
    const quadA=Math.abs(A)===1&&B===2*A&&C0===0;
    const quadB=Math.abs(C0)===1&&B===2*C0&&A===0;
    const quadC=Math.abs(A)===1&&B===-A&&C0===A;
    if(h!==1||!(quadA||quadB||quadC))throw Error("unexpected fan");
    const key=h+"|"+[A,B,C0];formCounts[key]=(formCounts[key]??0)+1;
    // The verified forms prove nonnegative integer solutions have both coords <=1.
    for(let x=0;x<=1;x++)for(let y=0;y<=1;y++)
      if(Math.abs(det2(add(sc(a,x),sc(b,y))))===1)allM.add(add(sc(a,x),sc(b,y)).join(","));
  }else throw Error("unexpected projection");
}
if(edges.length!==18||nonempty!==1800||invert!==1116||cones.size!==30||allM.size!==12)
  throw Error("unexpected counts");
console.log(JSON.stringify({edges:edges.length,total:edges.length**3,nonempty,
  invert,maxProj,cones:cones.size,formCounts,unimodular:[...allM].sort()},null,2));
