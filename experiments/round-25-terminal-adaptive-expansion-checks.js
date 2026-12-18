// Exact finite checks of XXV all-puncture square identities and terminal-adaptive Cauchy.
// The model has 3 rows, 9 globally coordinate-distinct physical points per row.
const N=3,H=9,n=N*H,j=4,points=[];
for(let i=0;i<N;i++)for(let q=1;q<=H;q++){const x=i*H+q,y=100*i+(2**i)*x;points.push([x,y,i]);}
if(new Set(points.map(v=>v[0])).size!==n||new Set(points.map(v=>v[1])).size!==n)throw Error('physical distinctness');
const key=v=>v.join(','),parse=s=>s.split(',').map(Number),plus=(a,b)=>a.map((v,i)=>v+b[i]),minus=(a,b)=>a.map((v,i)=>v-b[i]);
const counts=[new Map([['0,0,0',1]])];
for(let h=1;h<=j;h++){
 const M=new Map();for(const [s,c] of counts[h-1])for(const z of points){const t=key(plus(parse(s),z));M.set(t,(M.get(t)||0)+c);}
 counts.push(M);
}
const square=h=>[...counts[h].values()].reduce((v,c)=>v+BigInt(c)*BigInt(c),0n);
const pow=(a,b)=>BigInt(a)**BigInt(b);
let squareChecks=0,terminalChecks=0,predictChecks=0;
for(let k=0;k<=j;k++){
 let total=0n; const perT=new Map();
 for(const [a,ca] of counts[k])for(const [b,cb] of counts[j-k]){
  const t=key(plus(parse(a),parse(b))), val=BigInt(ca)*BigInt(cb)*BigInt(cb);
  perT.set(t,(perT.get(t)||0n)+val);total+=val;
 }
 if(total!==pow(n,k)*square(j-k))throw Error('all-k square identity');
 if(perT.size!==counts[j].size)throw Error('terminal support mismatch');
 for(const [t,num] of perT){
  const c=BigInt(counts[j].get(t)); // Xi_t,k >=1
  if(pow(n,k)*num<c*c)throw Error('Cauchy lower');
  terminalChecks++;
 }
 squareChecks++;
}
// For 80 actual terminal values choose a different alphabet by largest conditional label counts.
// Forecast a pair by selecting only distinct (or repeated) target values in that adaptive alphabet.
// Check exact Cauchy in joint marginal (no floating-point).
const terminals=[...counts[j].entries()].sort((a,b)=>b[1]-a[1]).slice(0,80);
for(const [t,c] of terminals){
 const z=parse(t);const alphabet=points.slice().sort((a,b)=>(counts[j-1].get(key(minus(z,b)))||0)-(counts[j-1].get(key(minus(z,a)))||0)).slice(0,5);
 let A=0n,Xi=0n,all=0n;
 const keys=new Set(alphabet.map(key));
 for(const a of points)for(const b of points){
  const v=BigInt(counts[j-2].get(key(minus(z,plus(a,b))))||0);
  all+=v;Xi+=v*v;if(keys.has(key(a))&&keys.has(key(b)))A+=v;
 }
 if(all!==BigInt(c)||A*A>25n*Xi)throw Error('adaptive forecast Cauchy');
 predictChecks++;
}
console.log({n,j,totalTerminals:counts[j].size,collisionCount:square(j).toString(),squareChecks,terminalChecks,predictChecks});