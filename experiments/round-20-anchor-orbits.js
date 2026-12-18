// Round XX. Exact finite check of two-output residue component signals.
"use strict";
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function ds(n){let a=[];for(let i=1;i<=n;i++)if(n%i===0)a.push(i);return a}
let tests=0,prods=0,sums=0,restricted=0,quotientChecks=0;
for(let mask=1;mask<(1<<8);mask++){
 let C=[];for(let y=1;y<=8;y++)if(mask>>(y-1)&1)C.push(y);
 if(C.length<2)continue;
 for(let f of [1,2,3,6,12]){
 let V=C.map(y=>f*y),h=V.reduce((a,y)=>gcd(a,y-V[0]),0);
 for(let m of ds(h)){
 let parent=Array.from({length:m},(_,i)=>i);
 function find(i){while(parent[i]!==i)i=parent[i];return i}
 function join(a,b){parent[find(a)]=find(b)}
 for(let y of V)for(let w of V){let g=gcd(y,w);for(let t=0;t<m;t++)join(y/g*t%m,w/g*t%m)}
 let sp=new Map,pr=new Map;
 let unitPr=new Map, unitSp=new Map;
 let ps=ds(m).filter(p=>p>1&&ds(p).length===2);
 let profile=y=>ps.map(p=>{let k=0;while(y%p===0){k++;y/=p}return k}).join(",");
 // profile must handle integer passed by value per call; divisions by other
 // primes earlier in the map cannot change the current prime's valuation.
 let unit=Array.from({length:m},(_,a)=>a).filter(a=>gcd(a,m)===1);
 let unParent=Array.from({length:m},(_,i)=>i);
 function uf(i){while(unParent[i]!==i)i=unParent[i];return i}
 for(let y of V)for(let w of V)if(profile(y)===profile(w)){
  let g=gcd(y,w);for(let a of unit){
   let i=y/g*a%m,j=w/g*a%m;unParent[uf(i)]=uf(j);
  }
 }
 function same(map,key,val){if(map.has(key)&&map.get(key)!==val)throw Error('not a function');map.set(key,val)}
 for(let x=1;x<=48;x++)for(let y of V){let v=find(x%m);same(sp,x+y,v);sums++;same(pr,x*y,v);prods++;
 if(gcd(x,m)===1){same(unitSp,x+y,uf(x%m));same(unitPr,x*y,uf(x%m));restricted++}}
 let direct=Array.from({length:m},(_,i)=>i);
 function df(a){while(direct[a]!==a)a=direct[a];return a}
 // Realize every residue-edge witness at bounded positive operands, incl t=m for 0.
 let byProd=new Map;
 for(let x=1;x<=m*Math.max(...V);x++)for(let y of V){let z=x*y,r=x%m;
 if(byProd.has(z)){direct[df(r)]=df(byProd.get(z))}else byProd.set(z,r)}
 for(let i=0;i<m;i++)for(let j=0;j<m;j++){if((df(i)===df(j))!==(find(i)===find(j)))throw Error('wrong exact quotient');quotientChecks++;}
 tests++;
 }}}
console.log(JSON.stringify({tests,sums,prods,restricted,quotientChecks}));