// Diagnostic only. Mathematical proofs have no effective matrix entry bound.
const ix=x=>(x%3+3)%3,om=[[1,0],[0,1],[-1,-1]], add=([a,b],[c,d])=>[a+c,b+d], norm=([a,b])=>a*a-a*b+b*b;
const f=[];
for(let a=0;a<3;a++)for(let b=0;b<3;b++)for(let c=0;c<3;c++){
 const p=[a,b,c];
 const S=[0,1,2].map(j=>norm(p.reduce((x,k,i)=>add(x,om[ix(k-j*i)]),[0,0]))).sort((a,b)=>a-b);
 if(S.join(",")!=="0,0,9"&&S.join(",")!=="3,3,3")throw Error(JSON.stringify(p));
 f.push(S.join(","));
}
const det=(x)=>x[0][0]*(x[1][1]*x[2][2]-x[1][2]*x[2][1])-x[0][1]*(x[1][0]*x[2][2]-x[1][2]*x[2][0])+x[0][2]*(x[1][0]*x[2][1]-x[1][1]*x[2][0]);
const sumcube=a=>a.reduce((s,x)=>s+x*x*x,0), mul=a=>a.reduce((s,x)=>s*x,1);
let detChecks=0;
for(let a=1;a<=3;a++)for(let b=1;b<=3;b++)for(let c=1;c<=3;c++)for(let d=1;d<=3;d++)for(let e=1;e<=3;e++)for(let f=1;f<=3;f++){
 const A=[a,b,c],B=[d,e,f],g=A.map((_,j)=>A.map((v,k)=>A[ix(j+k)]*B[ix(k-j)]));
 if(Math.abs(det(g))!==Math.abs(mul(A)*sumcube(B)-mul(B)*sumcube(A)))throw Error(JSON.stringify({g}));
 detChecks++;
}
let singletonChecks=0;
for(let a=-12;a<=12;a++)for(let b=-12;b<=12;b++)for(let c=-12;c<=12;c++)for(let d=-12;d<=12;d++){
 if(Math.abs(a*d-b*c)!==1)continue;
 let x=[-a-b,a,b],z=[-c-d,c,d];
 for(const sign of [1,-1]){
  const y=x.map((v,i)=>v+z[ix(i+sign)]).sort((a,b)=>a-b),u=x.map((v,i)=>v+z[ix(i-sign)]).sort((a,b)=>a-b);
  if(y[0]===y[1]||u[0]===u[1])continue;
  const g=[y[1]-y[0],y[2]-y[0],u[1]-u[0],u[2]-u[0]],v=Math.min(...g);
  if(g.filter(j=>j===v).length!==1)throw Error(JSON.stringify({x,z,sign,g}));
  singletonChecks++;
 }
}
if(f.filter(k=>k==="0,0,9").length!==9||detChecks!==729||singletonChecks!==5576)throw Error("coverage");
console.log(JSON.stringify({affinePhases:9,quadraticPhases:18,detChecks,singletonChecks}));