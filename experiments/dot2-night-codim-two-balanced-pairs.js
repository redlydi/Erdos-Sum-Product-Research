const V=[];for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a||b)V.push([a,b]);
const mod=x=>(x%3+3)%3, dot=(a,b)=>mod(a[0]*b[0]+a[1]*b[1]);
const results=[];
for(let t=4;t<=10;t++){
 let tot=0,saving=0,opposite=0,res=[];
 function rec(w,lo){
 if(w.length<t){for(let j=lo;j<8;j++)rec([...w,j],j);return;}
 const c=w.map(j=>V[j]),u=c[0];if(c.every(v=>!mod(u[0]*v[1]-u[1]*v[0])))return;
 if(mod(c.reduce((s,v)=>s+v[0],0))||mod(c.reduce((s,v)=>s+v[1],0)))return;
 let zero=[];for(let m=1;m<(1<<t)-1;m++){let a=0,b=0;for(let i=0;i<t;i++)if(m>>i&1){a+=c[i][0];b+=c[i][1];}if(!mod(a)&&!mod(b))zero.push(m);}
 if(zero.some((m,i)=>zero.slice(i+1).some(n=>!(m&n)&&(m|n)!==(1<<t)-1)))return;
 tot++;
 const equal=Array.from({length:t},()=>new Set());
 for(const z of V){const support=c.map((v,i)=>dot(v,z)?i:-1).filter(i=>i>=0);if(support.length===2){const [i,j]=support;equal[i].add(j);equal[j].add(i);}}
 let good=false;for(let i=0;i<t;i++)for(let j=i+1;j<t;j++)if(w[i]===w[j]){
  if(c.some((_,k)=>k!==i&&k!==j&&[...equal[k]].every(l=>l===i||l===j)))good=true;
 }
 if(good)saving++;else res.push(w);
 let use=false;for(let i=0;i<t;i++)for(let j=i+1;j<t;j++)if(!mod(c[i][0]+c[j][0])&&!mod(c[i][1]+c[j][1])){
  const outside=c.filter((_,k)=>k!==i&&k!==j),q=outside[0];
  if(outside.some(v=>mod(q[0]*v[1]-q[1]*v[0])))use=true;
 }if(use)opposite++;
 }
 rec([],0);results.push([t,tot,saving,res.length,opposite]);
}
if(JSON.stringify(results)!=="[[4,30,0,30,0],[5,80,72,8,32],[6,168,168,0,96],[7,216,216,0,96],[8,120,120,0,0],[9,0,0,0,0],[10,0,0,0,0]]")throw Error(JSON.stringify(results));
console.log(JSON.stringify(results));