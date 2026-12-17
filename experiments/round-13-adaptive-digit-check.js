// Exact carries and two-sided-light decoding for actual products, including repeated prime tags.
// Run: node experiments/round-13-adaptive-digit-check.js
"use strict";
const v=(x,p)=>{let j=0;while(x%p===0){j++;x/=p}return j};
const bit=(t,j)=>Math.floor(t/(2**j))%2;
const assert=(ok,m)=>{if(!ok)throw Error(m)};
const prefix=u=>u.join("");
let pairs=0,double=0,multi=0,ambigs=0,errors=0,highraw=0,carryOnes=0;
for(const A of [[1,2,3,4,6,8,9,12,16,24,36,48,72,96],Array.from({length:16},(_,i)=>2**i),[1,2,4,8,16,3,6,9,18,27,54,81,162,243],Array.from({length:16},(_,i)=>2**(i%4)*3**Math.floor(i/4))]){
 const primes=[2,3];
 const depths=primes.map(p=>Math.max(1,Math.ceil(Math.log2(1+Math.max(...A.map(a=>v(a,p)))))));
 const orders=[];
 function gen(sofar,count){if(count.every((c,i)=>c===depths[i])){orders.push(sofar);return}
 for(let i=0;i<primes.length;i++)if(count[i]<depths[i]){let c=count.slice();c[i]++;gen([...sofar,[primes[i],count[i]]],c)}}
 gen([],primes.map(_=>0));
 for(const O of orders){
  const words=new Map(A.map(a=>[a,O.map(([p,j])=>bit(v(a,p),j))]));
  const tr=new Map();for(const a of A){const w=words.get(a);for(let i=0;i<w.length;i++){const k=prefix(w.slice(0,i));if(!tr.has(k))tr.set(k,[0,0]);tr.get(k)[w[i]]++}}
  const mode=k=>Number(tr.get(k)[1]>tr.get(k)[0]);
  const lambda=k=>Math.min(...tr.get(k))/tr.get(k).reduce((a,b)=>a+b);
  for(const x of A)for(const y of A){pairs++;const z=x*y,wx=words.get(x),wy=words.get(y),W=new Map();
   let doubleCount=0;for(let i=0;i<O.length;i++)if(wx[i]!==mode(prefix(wx.slice(0,i)))&&wy[i]!==mode(prefix(wy.slice(0,i)))){
    const [p]=O[i];W.set(p,v(y,p));doubleCount++}
   double+=doubleCount;if(doubleCount>W.size)multi++;
   function walk(dec,rec){let xp="",yp="",C={2:0,3:0},idx=0,ierr=0,iraw=0,E=[],H=[];
    for(let i=0;i<O.length;i++){
     const [p,j]=O[i],zbit=bit(v(z,p),j),carry=C[p],hx=mode(xp),hy=mode(yp),lx=lambda(xp),ly=lambda(yp);
     // subtraction modulo 2; 2's complement parity works even when zbit-carry is negative
     const pairY=b=>((zbit-carry-b)%2+2)%2;let yy;
     if(W.has(p))yy=bit(W.get(p),j);
     else{
      const opt=[...new Set([hy,pairY(hx)])].filter(t=>tr.get(yp)[t]>0&&tr.get(xp)[pairY(t)]>0);
      assert(opt.length>0,"empty options");if(opt.length===1)yy=opt[0];
      else{if(!dec)ambigs++;const pred=lx<=ly?pairY(hx):hy;
       if(Math.min(lx,ly)>=0.35){if(dec){yy=rec.H[iraw++]}else{yy=wy[i];H.push(yy);highraw++}}
       else{idx++;if(dec){if(rec.E[ierr]===idx){yy=1-pred;ierr++}else yy=pred}
        else {yy=wy[i];if(yy!==pred){E.push(idx);errors++}}}
      }
     }
     let xx=pairY(yy);assert(xx===wx[i]&&yy===wy[i],"wrong decoded bit");xp+=xx;yp+=yy;
     C[p]=Math.floor((xx+yy+carry)/2);if(!dec)carryOnes+=C[p];
    }
    if(dec){assert(ierr===rec.E.length&&iraw===rec.H.length,"stream count");return}
    return {E,H}
   }
   walk(true,walk(false,null));
  }
 }
}
assert(pairs&&double&&multi&&ambigs&&highraw&&errors&&carryOnes,"unexercised case");
console.log(JSON.stringify({pairs,doubleLightBitEvents:double,pairsWithRepeatedDoubleLightOnOnePrime:multi,ambiguities:ambigs,rarePredictionErrors:errors,rawHighBits:highraw,nonzeroCarries:carryOnes}));