// Exact finite checks for the rigid complementary-packet and sparse Laurent identities.
// Run with node; no dependencies.
const fail=(b,s)=>{if(!b)throw Error(s)};
const N=5,H=N*N,I=Array.from({length:H},(_,i)=>2000+i),T=50000;
const slopes=[[2,1],[1,2],[3,1],[1,3],[1,1]], records=[];
for(let j=0;j<N;j++){const [a,b]=slopes[j];for(const u of I){
 let x,y;if(j===4){x=y=12*(T-u)}else{x=12*u*b/(a+b);y=12*u*a/(a+b)}
 fail(Number.isSafeInteger(x)&&Number.isSafeInteger(y),"scaled integer");
 records.push({j,u,x,y,ev:j<2?[1-2*j,0]:j<4?[0,5-2*j]:[0,0]});
}}
fail(new Set(records.map(z=>z.x)).size===N*H,"abscissae");
fail(new Set(records.map(z=>z.y)).size===N*H,"ordinates");
const diag=records.filter(z=>z.j===4), key=(x,y,a,b)=>[x,y,a,b].join(",");
const source=new Map();for(const z of records)for(const d of diag){
 const K=key(z.x+d.x,z.y+d.y,z.ev[0],z.ev[1]);source.set(K,(source.get(K)||0)+1)}
const hits=(z,X,Y,A,B)=>source.get(key(X-z.x,Y-z.y,A-z.ev[0],B-z.ev[1]))||0;
let broad=0;for(const z of records){const c=hits(z,12*T,12*T,0,0);
 fail(c===(z.j===4?0:1),"broad true terminal");broad+=c;}
const base=records[0];let tested=0,total2=0,max2=0;
for(const z of records.filter(z=>z.j===2||z.j===3)){
 const X=12*T-z.x+base.x,Y=12*T-z.y+base.y;
 const A=base.ev[0]-z.ev[0],B=base.ev[1]-z.ev[1];
 let count=0;for(const w of records)if(hits(w,X,Y,A,B)>0){
  fail(w.j===base.j||w.j===(z.j===2?3:2),"second-step row");
  count++}
 fail(count>=1&&count<=2*H,"second-step cap");
 tested++;total2+=count;max2=Math.max(max2,count);
}
// Weighted torus moment certificate: exact integer 2m energy by convolution.
const vs=[];for(let i=-2;i<=2;i++)for(let j=-2;j<=2;j++)for(let k=-2;k<=2;k++)
 if(Math.abs(i)+Math.abs(j)+Math.abs(k)<=3)vs.push([[i,j,k],1n+BigInt(Math.abs(13*i+7*j+5*k)%5)]);
let checked=0;for(const m of [2,3,4]){
 let f=new Map([["0,0,0",1n]]);for(let t=0;t<m;t++){
  const g=new Map();for(const [v,a] of vs)for(const [k,b] of f){const w=k.split(",").map(Number);
  const kk=w.map((u,j)=>u+v[j]).join(",");g.set(kk,(g.get(kk)||0n)+a*b)}f=g;}
 const lhs=[...f.values()].reduce((s,c)=>s+c*c,0n);
 const rhs=vs.reduce((s,[v,a])=>s+BigInt(4*m-1)**BigInt(v.reduce((t,c)=>t+Math.abs(c),0))*a*a,0n)**BigInt(m);
 fail(lhs<=rhs,"Laurent bound");checked++;
}
// Toy exact rank rigidity vs arbitrary row constants; arbitrary constants vanish under column differencing.
const W=[[1,2,3],[2,5,4],[3,2,4]];
const det=W[0][0]*(W[1][1]*W[2][2]-W[1][2]*W[2][1])-W[0][1]*(W[1][0]*W[2][2]-W[1][2]*W[2][0])+W[0][2]*(W[1][0]*W[2][1]-W[1][1]*W[2][0]);
const minor=(W[0][1]-W[0][0])*(W[1][2]-W[1][0])-(W[0][2]-W[0][0])*(W[1][1]-W[1][0]);
fail(det!==0&&minor!==0,"rigidity witness");
console.log({records:records.length,broad,sourcePairs:records.length*diag.length,tested,total2,max2,laurentMoments:checked,det,minor});