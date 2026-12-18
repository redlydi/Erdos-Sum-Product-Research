// Exact quotient-block fixture for XXVI. Bounded-catalog asymptotics are in the proof.
'use strict';
const ck=(b,s)=>{if(!b)throw Error(s)};
function det(A){if(!A.length)return 1n;if(A.length===1)return A[0][0];let z=0n;
 for(let i=0;i<A.length;i++)z+=(i%2?-1n:1n)*A[0][i]*det(A.slice(1).map(r=>r.filter((_,k)=>k!==i)));return z}
const rr=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73],
 N=rr.length,T=10n**150n,xs=new Set(),ys=new Set();
for(let i=0;i<N;i++)for(let u=0;u<N;u++)for(let v=0;v<N;v++){
 const w=BigInt(u)+T*BigInt(v),x=BigInt(10000*i)+w,y=BigInt(10000*i)+BigInt(rr[i])*w;
 ck(!xs.has(x)&&!ys.has(y),'not physical');xs.add(x);ys.add(y);}
const j=4, r=rr.slice(0,j), rows=[];
for(let a=0;a<N;a++)for(let b=0;b<N;b++)for(let c=0;c<N;c++){
 const d=40-a-b-c;if(d<0||d>=N||2*a+3*b+5*c+7*d!==170)continue;
 rows.push([a,b,c,d].map(z=>BigInt(z-10)));}
let basis=[];
for(const u of rows){if(!basis.length){if(u.some(z=>z!==0n))basis=[u];}else if(basis.length<2){
 if([...Array(4)].some((_,i)=>[...Array(4)].some((_,k)=>basis[0][i]*u[k]!==basis[0][k]*u[i])))basis.push(u);}}
ck(basis.length===2,'one-axis fixture lacks dimension two');
const M=[];
for(let a=0;a<2;a++)for(let u of basis)M.push(Array.from({length:8},(_,k)=>k%2===a?u[k>>1]:0n));
// In E/L each true row block is 2-dimensional. Any two distinct blocks are direct
// and generate the quotient; keeping their complement fixed allows <=1 filling.
let count=0;
for(let p=0;p<4;p++)for(let q=p+1;q<4;q++){
 const P=[2*p,2*p+1,2*q,2*q+1],J=[0,1,2,3,4,5,6,7].filter(i=>!P.includes(i)),
 B=M.map(z=>J.map(i=>z[i])),D=det(B);ck(D!==0n,'two blocks not direct');
 const seen=new Set();for(const u of rows){const key=J.filter(i=>i%2===0).map(k=>u[k>>1]).join(',');
   ck(!seen.has(key),'hidden-block projection lost uniqueness');seen.add(key);}
 for(let h=0;h<J.length;h++){
   const C=P.map(i=>det(B.map((z,l)=>z.map((t,k)=>h===k?-M[l][i]:t))));
   const den=C.reduce((s,z,i)=>s+z*(P[i]%2?T:1n),0n),num=C.reduce((s,z,i)=>s+z*(P[i]%2?T:1n)*BigInt(r[P[i]>>1]),0n);
   ck(den!==0n&&num===den*BigInt(r[J[h]>>1]),'bad hidden slope');count++;
 }}
// Genuine elimination of a third short-dependent coefficient:
for(let u=0;u<=4;u++)for(let v=0;v<=4;v++)for(let w=0;w<=4;w++)
 ck(BigInt(u)+T*BigInt(v)+(3n*T-2n)*BigInt(w)===BigInt(u-2*w)+T*BigInt(v+3*w),'row elimination');
console.log('XXVI unrestricted D fixture: '+xs.size+' actual records, '+rows.length**2+
 ' fixed-row fillings; all 6 two-block projections direct, '+count+' hidden coefficient ratios.');