// Node >=18, standalone exact diagnostics for XXV; no external dependency.
"use strict";
const out={}; const ok=(x,m)=>{if(!x)throw Error(m)};
function comb(n,k){let out=[];function f(a,v){if(v.length===k){out.push(v);return;}for(let i=a;i<=n-(k-v.length);++i)f(i+1,[...v,i])}f(0,[]);return out;}
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a}
function rank(rows){if(!rows.length)return 0;let a=rows.map(r=>r.map(BigInt)),n=a.length,m=a[0].length,h=0;for(let j=0;j<m&&h<n;j++){let i=h;while(i<n&&a[i][j]===0n)i++;if(i===n)continue;[a[i],a[h]]=[a[h],a[i]];for(let k=h+1;k<n;k++){let z=a[k][j];if(z===0n)continue;let p=a[h][j],d=gcd(z,p);p/=d;z/=d;let g=0n;for(let v=j+1;v<m;v++){a[k][v]=p*a[k][v]-z*a[h][v];g=gcd(g,a[k][v])}a[k][j]=0n;if(g>1n)for(let v=j+1;v<m;v++)a[k][v]/=g;}h++;}return h}
function plus(a,b,t=1n){for(let [x,c] of b)a.set(x,(a.get(x)||0n)+c*t);for(let[x,c]of a)if(c===0n)a.delete(x);return a}
// Formal squarefree determinant of given columns, expanded as masks of independent basis slopes.
function minor(W,J){const n=W.length,b=W[0].length;function rec(i,js){if(i===n)return new Map([[0,1n]]);let ans=new Map();for(let j=0;j<js.length;j++){let c=js[j],w=BigInt(W[i][c%b])*((j%2)?-1n:1n)*(c<b?-1n:1n);if(!w)continue;let a=rec(i+1,js.filter((_,k)=>j!==k));for(let[z,v]of a){let k=z|(c<b?(1<<i):0);ans.set(k,(ans.get(k)||0n)+w*v)}}for(let[k,v]of ans)if(!v)ans.delete(k);return ans}return rec(0,J)}
function collect(P,rs){let a=new Map;for(let[mask,c]of P){let z=1n;for(let i=0;i<rs.length;i++)if(mask&(1<<i))z*=BigInt(rs[i]);a.set(z,(a.get(z)||0n)+c)}for(let[z,c]of a)if(!c)a.delete(z);return a}
function val(P){let v=0n;for(let[z,c]of P)v+=z*c;return v}
function bits(v){let r=0;for(;v;v&=v-1)r++;return r}
function projH(t,x){let p=BigInt(t[0]*x+t[1]),q=BigInt(t[2]*x+t[3]),d=gcd(p,q);ok(d!==0n,'basepoint');if(p<0n)p=-p;if(q<0n)q=-q;return (p>q?p:q)/d;}
let co=0,pure=0,add=0,he=0,pm=0;
for(const r of [[1,2,3,5,7,11,13],[1,2,4,8,16,32,64],[2,3,6,9,12,18,24]]){
 const W=Math.max(...r)+1;
 for(let B of comb(r.length,3)){let rs=B.map(i=>r[i]),ws=rs.map(x=>[1,x]);let J=comb(4,3).find(C=>val(collect(minor(ws,C),rs))!==0n),ell=[0,1,2,3].find(i=>!J.includes(i));ok(J,'pencil rank');
 let v=[null,null,null,null];v[ell]=minor(ws,J);for(let k=0;k<3;k++)v[J[k]]=plus(new Map,minor(ws,J.map((x,j)=>j===k?ell:x)),-1n);
 for(let i=0;i<r.length;i++){if(B.includes(i))continue;let Q=plus(plus(new Map,v[0]),v[1],BigInt(r[i])),P=plus(plus(new Map,v[2]),v[3],BigInt(r[i]));let Q0=collect(Q,rs),P0=collect(P,rs),z=BigInt(r[i]);ok(val(Q0)!==0n && val(P0)===z*val(Q0),'Cramer');let dsQ=new Set([...Q.keys()].map(bits)),dsP=new Set([...P.keys()].map(bits));ok(dsQ.size===1&&dsP.size===1&&[...dsP][0]===[...dsQ][0]+1,'degrees');co++;
 if([...Q0.keys()].some(q=>P0.has(q*z)))pure++;else{let terms=[...[...P0].map(([a,b])=>[a*b,1]),...[...Q0].map(([a,b])=>[-a*b*z,0])];let mixed=0;while(terms.length){let f=0;for(let n=1;n<=terms.length&&!f;n++)for(let ix of comb(terms.length,n)){if(ix.reduce((s,j)=>s+terms[j][0],0n)===0n){let flags=new Set(ix.map(j=>terms[j][1]));if(flags.size===2){ok(ix.filter(j=>terms[j][1]).reduce((s,j)=>s+terms[j][0],0n)!==0n,'nondegenerate cross packet');mixed++}let kept=terms.filter((_,j)=>!ix.includes(j));terms=kept;f=1;break;}}ok(f,'zero packet decomposition');}ok(mixed>0,'crossing');pm+=mixed;add++;}
 for(let t of [[1,0,0,1],[0,1,1,0],[1,-r[i],0,1],[0,1,1,-r[i]],[2,-9,3,4],[-11,99,1,-6]]){let rhs=BigInt(W)*(2n*BigInt(W))**3n*rs.reduce((p,x)=>p*projH(t,x),1n);ok(projH(t,r[i])<=rhs,'PGL height');he++;}
 }}}
Object.assign(out,{cofactorCases:co,trueProductRepair:pure,requiresTrueAdditivePacket:add,crossingPackets:pm,projectiveHeights:he});
// 4x4 bipartite words e_i+f_j, slopes a_i q_j. The displayed four generic kernels in
// the manuscript/notes (constant +/- variations in X,Y; physical and reciprocal)
// imply universal rank<=12. Unique prime names separate all formal numeric monomials.
let as=[2,3,5,7],qs=[11,13,17,19],M=[],R=[];for(let i=0;i<4;i++)for(let j=0;j<4;j++){let w=Array(8).fill(0);w[i]=w[4+j]=1;let r=as[i]*qs[j];R.push(r);M.push([...w.map(x=>-r*x),...w])}ok(rank(M)===12,'generic rank hit');
let bases=0,paths=0;for(let B of comb(16,12)){if(rank(B.map(i=>M[i]))!==12)continue;bases++;let adj=Array.from({length:8},()=>[]);for(let e of B){let a=e>>2,b=4+(e%4);adj[a].push([b,e]);adj[b].push([a,e]);}for(let e=0;e<16;e++){let a=e>>2,b=4+(e%4),seen=new Set([a]),q=[[a,[]]],found;while(q.length&&!found){let[x,path]=q.shift();for(let[y,edge]of adj[x])if(!seen.has(y)){seen.add(y);let p=[...path,edge];if(y===b){found=p;break;}q.push([y,p]);}}ok(found&&found.length%2===1,'affine basis exchange');let u=1n,v=1n;found.forEach((f,k)=>k%2?v*=BigInt(R[f]):u*=BigInt(R[f]));ok(u===BigInt(R[e])*v,'true ternary squarefree exchange');paths++;}}
Object.assign(out,{trueBases:bases,allBasisTernaryChecks:paths});
let dc=0;function sum(A,B,n){let r=new Set;for(let a of A)for(let b of B)r.add((a+b+n)%n);return r};
for(let n of [4,8,9,10,15,16,25,27,32,49])for(let t=0;t<16;t++){let gs=R.map((_,e)=>((t+1)*(e>>2)**2+(2*t+3)*(e%4)+(e%4)**2)%n),G=new Set(gs),D=sum(G,new Set([...G].map(x=>(n-x)%n)),n),power=new Set([0]);for(let l=1;l<=3;l++){power=sum(power,D,n);for(let c=0;c<n;c++){let k=12-rank(M.filter((_,i)=>gs[i]===c));ok(BigInt(G.size)<=3n**BigInt(k)&&BigInt(power.size)<=BigInt(4*l+1)**BigInt(k),'relative composite dilate');dc++}}}
out.compositeRelativeDilates=dc;console.log(JSON.stringify(out));