// Exact checks of the elliptic fixture in the Round XI Shifts note.
function check(p){
 function mod(a){return (a%p+p)%p;}
 function trim(a){while(a.length&&a.at(-1)===0)a.pop();return a;}
 function rem(a,b){a=[...a];let k=1;while(mod(k*b.at(-1))!==1)k++;
 while(a.length>=b.length){let r=a.length-b.length,c=mod(a.at(-1)*k);
  for(let i=0;i<b.length;i++)a[i+r]=mod(a[i+r]-c*b[i]);trim(a);}
 return a;}
 let k=1547,P=4752;
 let f=[P*P,-2*P*k-4*P,k*k+2*P-8*P,-2*k-4*P,1].map(mod);
 let a=f,b=f.slice(1).map((v,i)=>mod(v*(i+1)));trim(b);
 while(b.length){let c=rem(a,b);a=b;b=c;}
 let count=2;
 for(let x=0;x<p;x++){let v=f.reduceRight((s,c)=>mod(c+s*x),0);
 for(let y=0;y<p;y++)count+=(mod(y*y)===v);}
 if(a.length!==1||count!==({17:18,19:15}[p]))throw Error('fixture failed');
 return {p,f,count,gcdDegree:a.length-1};
}
console.log(JSON.stringify([17,19].map(check)));