// Exact D=2 row-dependent digit-bank Cramer test for Slopes XXVI. Node.
'use strict';
const ck=(b,s)=>{if(!b)throw Error(s)};
function det(A){if(!A.length)return 1n;if(A.length===1)return A[0][0];
 let v=0n;for(let i=0;i<A.length;i++)v+=(i%2?-1n:1n)*A[0][i]*det(A.slice(1).map(z=>z.filter((_,k)=>k!==i)));return v}
function sets(n,k){let R=[];function f(a,i){if(a.length===k)R.push(a);
 else for(;i<n;i++)f([...a,i],i+1);}f([],0);return R;}
const N=9,D=2,j=3,sl=[2,3,5,7,11,13,17,19,23],xs=new Set(),ys=new Set(),A=[];
for(let i=0;i<N;i++){const a=1+i%3,b=9*a+i;A.push(a,b);
 for(let u=0;u<9;u++)for(let v=0;v<9;v++){
  const h=a*u+b*v,x=100000*i+h,y=200000*i+sl[i]*h;
  ck(!xs.has(x)&&!ys.has(y),'not physical');xs.add(x);ys.add(y);}}
const a=A.slice(0,6),b=a.map((z,k)=>z*sl[k>>1]),center=[4,4,4,4,4,4];
const lin=(u,v)=>u.reduce((s,z,i)=>s+z*v[i],0),X=lin(center,a),Y=lin(center,b);
let n=0,M=[];
for(let code=0;code<9**6;code++){let q=code,u=[];
 for(let k=0;k<6;k++){u.push(q%9);q=Math.floor(q/9);}
 if(lin(u,a)!==X||lin(u,b)!==Y)continue;n++;
 if(M.length<4){
  const c=[...M,u.map(t=>BigInt(t-4))];
  if(sets(6,c.length).some(S=>det(c.map(row=>S.map(i=>row[i])))!==0n))M=c;
 }}
ck(M.length>=2,'insufficient moves in finite data');
const da=a.map(BigInt),db=b.map(BigInt);let masks=0,hidden=0;
for(const J of sets(6,M.length)){const B=M.map(row=>J.map(i=>row[i])),d=det(B);if(!d)continue;
 const G=[0,1,2,3,4,5].filter(i=>!J.includes(i)),known=new Set(G.map(k=>k>>1));masks++;
 for(let h=0;h<J.length;h++){
  const num=G.map(i=>det(B.map((row,l)=>row.map((v,q)=>q===h?-M[l][i]:v))));
  const Ahat=num.reduce((s,v,l)=>s+v*da[G[l]],0n), Bhat=num.reduce((s,v,l)=>s+v*db[G[l]],0n);
  ck(Ahat===d*da[J[h]]&&Bhat===d*db[J[h]],'wrong simultaneous linear readouts');
  ck(Bhat===BigInt(sl[J[h]>>1])*Ahat,'wrong physical slope');
  if(!known.has(J[h]>>1))hidden++;
 }}
ck(hidden>0,'no hidden coefficients on this fixture');
console.log('XXVI digit bank: '+xs.size+' actual records, '+n+' same-terminal fillings on three true rows; '+
 'digit affine dimension '+M.length+' in six slots; '+masks+' Cramer masks and '+hidden+' hidden coefficient ratios.');