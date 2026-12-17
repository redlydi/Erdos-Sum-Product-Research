// Run with node; finite checks of the local-order spectrum bound.
let state=171717, cases=0, tight=0;
function rnd(M){state=(Math.imul(1664525,state)+1013904223)>>>0;return state%M;}
function vectors(d,H,prefix=[],out=[]){if(!d){out.push(prefix);return out;}
 for(let j=-H;j<=H;j++)vectors(d-1,H-Math.abs(j),[...prefix,j],out);return out;}
function val(a,p){let v=0; a=Math.abs(a);while(a%p===0){a/=p;v++;}return v;}
for(let d=1;d<=4;d++)for(let H=1;H<=10;H++){
 let U=vectors(d,H);
 for(let test=0;test<30;test++){
  let coeff=Array.from({length:d},()=>rnd(20001)-10000);
  let f=U.map(u=>u.reduce((v,x,i)=>v+x*coeff[i],0)).filter(x=>x!==0);
  for(let p of [2,3,5,7,11,101]){
   let r=new Set(f.map(x=>val(x,p))).size;
   let bound=Math.floor(d*(1+Math.log(H)/Math.log(p))+1e-10);
   if(r>bound)throw Error(JSON.stringify({d,H,p,coeff,r,bound}));
   cases++;if(r===bound)tight++;
  }
 }
}
console.log(JSON.stringify({cases,tight}));