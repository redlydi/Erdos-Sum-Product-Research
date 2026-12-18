// Node.js. Exact nested-lattice torsion checks in Z^2, including rank-changing quotients.
// These finite tests target the new integral chain lemma, not full Slopes.
'use strict';
const chk=(x,s)=>{if(!x)throw Error(s)};
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);return b?gcd(b,a%b):a}
function eg(a,b){if(!b)return [Math.abs(a),Math.sign(a),0];let [g,x,y]=eg(b,a%b);return [g,y,x-Math.trunc(a/b)*y]}
const det=(u,v)=>u[0]*v[1]-u[1]*v[0];
function basis(V){V=V.filter(v=>v[0]||v[1]);if(!V.length)return [];
 let D=0;for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)D=gcd(D,det(V[i],V[j]));
 if(!D){let u=V[0],g=gcd(...u);u=u.map(x=>x/g);let i=u[0]?0:1;
 return [u.map(x=>x*V.reduce((a,v)=>gcd(a,v[i]/u[i]),0))]}
 let y=0,x=0;for(let v of V){let [g,a,b]=eg(y,v[1]);x=a*x+b*v[0];y=g}let h=D/y;
 x=((x%h)+h)%h;return [[h,0],[x,y]]}
function coords(L,v){if(L.length===0){chk(!v[0]&&!v[1],'not zero');return []}
 if(L.length===1){let u=L[0],i=u[0]?0:1;chk(!det(v,u)&&Number.isInteger(v[i]/u[i]),'bad rank1 inclusion');return [v[i]/u[i]]}
 let b=v[1]/L[1][1],a=(v[0]-b*L[1][0])/L[0][0];chk(Number.isInteger(a)&&Number.isInteger(b),'bad rank2 inclusion');return [a,b]}
function tors(L,Lp){if(!Lp.length)return 1;let C=Lp.map(v=>coords(L,v));if(Lp.length===1)return C[0].reduce(gcd,0);return Math.abs(det(C[0],C[1]))}
const V=[[1,0],[0,1],[2,0],[6,0],[2,2],[0,3],[-1,1],[3,-3]],L=basis(V);
const fullIndices=[];for(let i=0;i<V.length;i++)for(let k=i+1;k<V.length;k++)if(det(V[i],V[k]))fullIndices.push(tors(L,[V[i],V[k]]));
let chains=0,steps=0,rankDropWithTorsion=0,maxProduct=0;
function test(chain){let old=L,t=1;for(const W of chain){let cur=basis(W),f=tors(old,cur);t*=f;steps++;if(cur.length<old.length&&f>1)rankDropWithTorsion++;
 old=cur;}chk(fullIndices.some(v=>v%t===0),'no primitive basis index divisible by full torsion charge');maxProduct=Math.max(maxProduct,t);chains++}
test([[[2,0],[6,0]],[[6,0]],[]]);
// Every assignment of each of the 8 generators to first deletion level 0,1,2,3.
for(let mask=0;mask<4**V.length;mask++){let t=mask,d=[];for(let i=0;i<V.length;i++){d.push(t%4);t=Math.floor(t/4)}
 test([0,1,2].map(h=>V.filter((v,i)=>d[i]>h)))}
chk(rankDropWithTorsion>0&&maxProduct>=6,'vacuous');
console.log(JSON.stringify({chains,steps,rankDropWithTorsion,maxProduct}));