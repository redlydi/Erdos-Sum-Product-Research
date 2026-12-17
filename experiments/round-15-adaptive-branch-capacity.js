// Exact elementary regression for the leading signed dyadic probe.
// All arithmetic deciding a frequency or dyadic boundary is BigInt.
const n=4,D=16,base=2n**BigInt(D);
const tag=n=>{if(n===0n)return null;let x=n<0n?-n:n;return [n<0n?-1:1,x.toString(2).length-1];};
const lex=(v,r)=>{let a=0n;for(let i=r-1;i>=0;i--)a=a*base+129n*BigInt(v[i]);let t=tag(a);if(!t)return null;const k=t[1]-7;const i=Math.floor(k/D);return [i,t[0],k-i*D];};
let cnt=0,probes=0,maxd=0,zeroCount=0;const words=[];
function visit(v){if(v.length<n){for(let h=-4;h<=4;h++)visit([...v,h]);return;}
 let r=n,depth=0,ret=[];while(true){let x=lex(v,r);probes++;depth++;if(x===null)break;if(x[0]>=r||x[0]<0)throw Error('invalid index');ret.push(x);r=x[0];}
 let want=[];for(let i=n-1;i>=0;i--){let t=tag(BigInt(v[i]));if(t)want.push([i,...t]);}
 if(JSON.stringify(ret)!==JSON.stringify(want)||depth!==want.length+1)throw Error('decode failure');
 cnt++;if(!want.length)zeroCount++;maxd=Math.max(maxd,depth);
}
visit([]);console.log(JSON.stringify({cnt,probes,maxd,zeroCount}));