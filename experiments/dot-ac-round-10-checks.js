// Run with Node. Exact finite fixtures, not a proof of ES.
const assert=(x,m)=>{if(!x)throw Error(m);};
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;};
let rect=0,both=0;
for(let k=2;k<=25;k++)for(let l=1;l<k;l++)if(gcd(k,l)===1)
for(let u=2;u<=25;u++)for(let v=1;v<u;v++)if(gcd(u,v)===1){
 const g=gcd(k-l,k+l),f=gcd(u-v,u+v),P=(k-l)/g,K=(k+l)/g,Q=(u-v)/f,U=(u+v)/f,
 dp=gcd(P,U),dm=gcd(Q,K),den=K*U/gcd(P*Q,K*U),a=k*u,b=l*v,c=l*u,d=k*v;
 assert(den===K*U/(dp*dm)&&gcd(dp,dm)===1,"denominator");
 assert(((a+b)/gcd(a,b))%(dp*dm)===0&&((c+d)/gcd(c,d))%(dp*dm)===0,"primitive traces");
 assert(Math.min(dp,dm)*den>=Math.max(K,U),"modulus");rect++;if(dp>1&&dm>1)both++;
}
assert(rect===39601&&both===752,"rectangle totals");
let mat=0;
function greedy(S,r){let basis=[],selected=0;
for(let i=0;i<6;i++)if((S>>i&1)&&basis.length<r){let x=i+1;for(const b of basis)x=Math.min(x,x^b);if(x){basis.push(x);basis.sort((a,b)=>b-a);selected|=1<<i;}}return selected;}
for(let a=0;a<64;a++)for(let b=0;b<64;b++)for(let r=1;r<=3;r++){assert((greedy(a|b,r)&~(greedy(a,r)|greedy(b,r)))===0,"merge");mat++;}
let graphs=0;const maxZero=[];
for(let n=1;n<=4;n++){let mz=0;for(let mask=0;mask<2**(n*n);mask++){let E=0,I=Array(n).fill(0),O=Array(n).fill(0);
for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(mask>>(i*n+j)&1){E++;O[i]++;I[j]++;}
let P=I.reduce((s,x,i)=>s+x*O[i],0);
assert(Math.max(0,4*E-n*n)**2<=64*n*P,"path inequality");if(P===0)mz=Math.max(mz,E);graphs++;
}maxZero.push(mz);}
assert(JSON.stringify(maxZero)==="[0,1,2,4]","quarter bound");
const A=[24,32,33,45,48,75,165,192,275,288,375,384],S=[240,320,408],P=[9216,12375];
const pairs=A.flatMap((x,i)=>A.slice(i).map(y=>[x,y]));
assert(S.every(s=>pairs.filter(([a,b])=>a+b===s).length===2),"sum reps");
assert(P.every(p=>pairs.filter(([a,b])=>a*b===p).length===3),"product reps");
assert(S.every(s=>P.every(p=>pairs.filter(([a,b])=>a+b===s&&a*b===p).length===1)),"incidence");
console.log({rectangles:rect,bothCrossModuli:both,matroidMerges:mat,directedGraphs:graphs,maxZeroPaths:maxZero,incidenceCells:6});
