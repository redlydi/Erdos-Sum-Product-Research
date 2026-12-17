// Node 20+; exact integer arithmetic for the local arithmetic tests.
'use strict';
const mod=(a,p)=>(a%p+p)%p;
function pow(a,n,p){let r=1n;for(a=mod(a,p);n;n>>=1n,a=a*a%p)if(n&1n)r=r*a%p;return r;}
function ell(a,p){const t=pow(a,(p-1n)/2n,p);if(t===0n)throw Error('nonunit');return +(t!==1n);}
function rootEll(a,p){if(p%4n!==1n||ell(a,p))throw Error('root');return +(pow(a,(p-1n)/4n,p)!==1n);}
function fac(x){let a=x<0n?-x:x;const f=new Map();for(let i=2n;i*i<=a;i+=i===2n?1n:2n){while(a%i===0n){f.set(i,(f.get(i)||0)+1);a/=i;}}if(a!==1n)f.set(a,1);return f;}
function square(a){if(a<0n)return false;if(a<2n)return true;let u=1n<<BigInt(Math.ceil(a.toString(2).length/2)); for(;;){let v=(u+a/u)/2n;if(v>=u)return u*u===a;u=v;}}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
function assert(b){if(!b)throw Error('failed');}
function tests(pp,k,Bp,e,tp){const h=ell(Bp,pp),u=ell(tp,pp);
 if(k%2)return u===e*h;
 if(pp%4n===1n)return h?e===0:u===e*rootEll(-Bp,pp);
 return h===1||(e===0&&u===0);
}
let sols=0,local=0;
for(let z=-220;z<=220;z++){if(!z)continue;const B=BigInt(z),f=fac(B);if([...f.values()].some(e=>e>3))continue;
 const ps=[...new Set([2n,...f.keys()])],tv=[1n,-1n];for(const p of ps)tv.push(...tv.map(x=>x*p));
 for(const t of tv)for(let l=0n;l<=8n;l++)for(let m=0n;m<=8n;m++){
  if(gcd(l,m)!==1n||!square(t**3n*l**4n+t*B*m**4n))continue;sols++;
  for(const [p,k] of f)if(p!==2n){const e=+(t%p===0n);assert(tests(p,k,B/p**BigInt(k),e,t/(e?p:1n)));local++;}
 }
}
let fibers=0,cells=0,rowsTested=0;
for(let x=1n;x<=42n;x++)for(let y=x;y<=42n;y++){
 const s=x**4n+y**4n,fs=fac(s);let c=1n;
 const O=[],T=[];for(const [p,v] of fs){const e=(4-v%4)%4;c*=p**BigInt(e);if(p!==2n&&e){assert(p%8n===1n);(e%2?O:T).push(p);}}
 const A=[...O,...T],Oset=new Set(O);fibers++;
 for(const [B,ps,sgn] of [[-(c**3n),A,-1], [4n*c**3n,A,-1], [c**2n,O,1],[-4n*c**2n,O,1]]){
  for(const p of ps){let bp=B,cp=c,v=0;while(bp%p===0n){bp/=p;v++;}while(cp%p===0n)cp/=p;v%=4;assert(v>0);rowsTested++;
   for(const q of [-1n,2n,...ps]){const e=+(q===p),tp=e?1n:q;
    let predicted;
    if(sgn===-1&&!Oset.has(p)&&ell(cp,p))predicted=!e;
    else {let diag=(sgn===-1&&!Oset.has(p))?rootEll(cp,p):ell(cp,p);predicted=ell(tp,p)===e*diag;}
    assert(predicted===tests(p,v,bp,e,tp));cells++;
   }
  }
 }
}
console.log({homogeneousSolutions:sols,localObstructionsChecked:local,actualFourthPowerPairs:fibers,twistRows:rowsTested,matrixEntriesChecked:cells});
