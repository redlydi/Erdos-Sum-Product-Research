// Exact diagnostic, not used in the unlimited-matrix proof.
const ix=i=>(i%3+3)%3, term=[[0,1],[1,2],[2,0],[1,0],[2,1],[0,2]];
const A=[];
for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)for(let c=-2;c<=2;c++)for(let d=-2;d<=2;d++)if(Math.abs(a*d-b*c)===1){
 const x=[-a-b,a,b],z=[-c-d,c,d];
 const f=term.map(([i,j])=>x[i]+z[j]);
 A.push({x,z,f,signed:f.slice(0,3).every(x=>!x)||f.slice(3).every(x=>!x)});
}
function gcd(a,b){return b?gcd(b,a%b):Math.abs(a);}
let charts=0,probes=0,withoutUnique=0;
for(const a of A)for(const b of A)if(!(a.signed&&b.signed))for(const d of [1,-1]){
 charts++;
 const F=[0,1,2].map(r=>term.map(([i,j])=>b.x[ix(d*(i-r))]+b.z[ix(d*(j-r))]));
 const bounds=new Map();
 for(const f of F)for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  let num=a.f[i]-a.f[j],den=f[j]-f[i];if(den<0){den=-den;num=-num;}
  if(den>0&&num>0){const g=gcd(num,den);num/=g;den/=g;bounds.set(num+"/"+den,[num,den]);}
 }
 const endpoints=[...bounds.values()].sort(([a,b],[c,d])=>a*d-c*b),tests=[];
 let p=[0,1];for(const q of endpoints){tests.push([p[0]+q[0],p[1]+q[1]],q);p=q;}tests.push([p[0]+p[1],p[1]]);
 for(const [u,v] of tests){
  probes++;
  const ties=F.map(f=>{const c=f.map((x,i)=>x*u+a.f[i]*v),lo=Math.min(...c);return c.map((z,i)=>z===lo?i:-1).filter(i=>i>=0);});
  if(ties.some(x=>x.length===1))continue;
  withoutUnique++;
  const keys=new Set();
  for(let r=0;r<3;r++)if(ties[r].length===2){
    keys.add(ties[r].map(i=>term[i].map(k=>ix(k+r)).join("")).sort().join("/"));
  }
  if(keys.size<2)throw Error(JSON.stringify({a,b,d,u,v,ties}));
 }
}
if(charts!==21344||probes!==400736||withoutUnique!==584)throw Error(JSON.stringify({charts,probes,withoutUnique}));
console.log(JSON.stringify({charts,probes,withoutUnique,failures:0}));