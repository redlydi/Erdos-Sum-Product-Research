// Exact small checks for simultaneous physical frames. Run: node this-file.js
// Actual rational lines (integer points), not simulations of all-law failure.
'use strict';
function checks() {
  const idx=n=>Array.from({length:n},(_,i)=>i), assert=(b,s)=>{if(!b)throw Error(s)};
  const sub=(xs,k)=>k===0?[[]]:xs.flatMap((x,i)=>sub(xs.slice(i+1),k-1).map(z=>[x,...z]));
  const key=(x,y)=>x+','+y, decode=k=>k.split(',').map(Number);
  function conv(M,A){const out=new Map; for(const [w,c] of M){const [x,y]=decode(w);
    for(const [a,b] of A){const z=key(x+a,y+b);out.set(z,(out.get(z)||0)+c)}}return out}
  const out={palettes:0,signedSourceSumChecks:0,targetSubsetChecks:0,translatedBlockChecks:0,
    simultaneousFrameTests:0,iidEnergyTests:0};
  const H=6,D=5,Q=2,target=1000,J=5,shapes=[[-5,-3,-1,1,3],[-4,-3,-2,-1,1],
    [-3,-2,-1,1,2],[-5,-4,-3,1,2],[-2,-1,1,2,3]],scales=[7,11,13,17,19];
  let allrows=new Set, frames=[];
  for(let j=0;j<J;j++){let P=shapes[j].map(d=>target+scales[j]*d);out.palettes++;
    assert(P.every(r=>r>0&&!allrows.has(r)&&r!==target),'fresh rows');for(let r of P)allrows.add(r);
    // Each row has an arbitrary fixed translation; omit it in these tests of translated sums.
    // To realize globally distinct physical coordinates, use row translations (10^5*r,10^8*r).
    // For consecutive abscissae all signed source sums are translations of the positive sum.
    const S=[];
    for(let mask=0;mask<2**P.length;mask++){let rows=P.filter((_,i)=>mask>>i&1);
      let M=new Map([['0,0',1]]);for(let r of rows)M=conv(M,idx(D).map(t=>[t,r*t]));
      // Explicitly check reflection gives the identical multiplicity histogram up to translation.
      for(let bits=0;bits<2**rows.length;bits++){let dx=0,dy=0;
        for(let i=0;i<rows.length;i++)if(bits>>i&1){dx-=D-1;dy-=rows[i]*(D-1)}
        const signed=rows.reduce((m,r,i)=>conv(m,idx(D).map(t=>{
          const u=(bits>>i&1)?-t:t;return[u,r*u]})),new Map([['0,0',1]]));
        assert(signed.size===M.size,'support size');
        for(const [w,c] of M){let [x,y]=decode(w);assert(signed.get(key(x+dx,y+dy))===c,'reflection')}
        assert(Math.max(...signed.values())<=Q**rows.length,'admissibility');out.signedSourceSumChecks++}
      S.push({M,rows});
    }
    let cert=new Set;
    for(const U of sub(idx(H),D)){out.targetSubsetChecks++;let found=false;
      for(const {M,rows} of S){let bins=new Map;
        for(const t of U)for(const [w,c] of M){let [x,y]=decode(w),v=key(x+t,y+target*t);
          if(!bins.has(v))bins.set(v,{c:0,pts:[]});const b=bins.get(v);b.c+=c;b.pts.push(t)}
        for(const b of bins.values())if(b.c>Q**(1+rows.length)){
          assert(b.pts.length>Q,'pigeonhole target multiplicity');found=true;out.translatedBlockChecks++;
          for(const F of sub(b.pts,3))cert.add(F.join(','));}
      }
      assert(found,'every D-subset blocks extension');
    }frames.push(cert);
    // Actual iid comparison for m=2,3 on these source labels, with exact positive slope product.
    for(const m of [2,3]){let M=new Map([['0,0,1',1]]);
      for(let v=0;v<m;v++){let A=new Map;
        for(const [w,c]of M){let [x,y,p]=decode(w);for(const r of P)for(let t=0;t<D;t++){
          let z=[x+100000*r+t,y+100000000*r+r*t,p*r].join(',');A.set(z,(A.get(z)||0)+c)}}M=A}
      let den=(D*P.length)**(2*m),num=[...M.values()].reduce((s,c)=>s+c*c,0),ub=0;
      function visit(word){if(word.length===2*m){let d=new Set(word).size;ub+=(Q/D)**d;return}
        for(let r of P)visit([...word,r])}visit([]);
      assert(num/den <= ub/P.length**(2*m)+1e-12,'iid upper');out.iidEnergyTests++;
    }
  }
  for(const n of [D,H])for(const X of sub(idx(H),n)){
    const all=sub(X,3),cnt=all.map(F=>frames.filter(C=>C.has(F.join(','))).length);
    assert(cnt.reduce((x,y)=>x+y,0)*sub(idx(D),3).length>=J*all.length,'three-frame mean');
    assert(Math.max(...cnt)>=Math.ceil(J/sub(idx(D),3).length),'common frame');out.simultaneousFrameTests++}
  return out;
}
console.log(JSON.stringify(checks()));
