/* Reproducible finite checks; run with node experiments/congruence-core-checks.js. */
function verifyCongruenceCore() {
  const assert = (ok, note) => { if (!ok) throw new Error(note); };
  const gcd = (a,b) => b === 0 ? Math.abs(a) : gcd(b,a%b);
  function powers(d) {
    const out=[];
    for (let p=2;p<=d;p++) if (d%p===0) {
      let q=1; while (d%p===0) { d/=p; q*=p; } out.push(q);
    }
    return out;
  }

  let localChecks=0, crossedChecks=0;
  for (let d=2;d<=14;d++) {
    const mod=d*d, pp=powers(d), prior=new Map();
    for (let x=0;x<mod;x++) for (let y=0;y<mod;y++) {
      const key=((x+y)%mod)*mod+((x*y)%mod);
      const local=pp.map(p=>[x%p,y%p].sort((a,b)=>a-b).join(":")).join("|");
      if (prior.has(key)) {
        assert(prior.get(key)===local,"unordered local lift");
        localChecks++;
      } else prior.set(key,local);
    }
  }

  for (let m=2;m<=12;m++) for (let n=2;n<=12;n++) {
    const l=m*n/gcd(m,n), prior=new Map();
    for (let x=1;x<=260;x++) {
      if(gcd(x,l)!==1) continue;
      for(let y=1;y<=260;y++){
        if(gcd(y,l)!==1) continue;
        const key=(x*y)*m*n+(x%m)*n+(y%n), q=l*gcd(l,x-y);
        if(prior.has(key)){
          const [old,oldq]=prior.get(key);
          assert(oldq===q && (x+y-old)%q===0,"crossed unit lift");
          crossedChecks++;
        } else prior.set(key,[x+y,q]);
      }
    }
  }

  let offsets=[0];
  for(const a of [15,70,612]) offsets=offsets.concat(offsets.map(x=>x+a));
  const ds=new Set();
  for(const x of offsets) for(const y of offsets){
    const a=x-y;
    for(let d=1;d*d<=a;d++) if(a%d===0){ds.add(d);ds.add(a/d);}
  }
  let best=0,bestMod=0;
  for(const d of ds){
    const f=new Map();
    for(const x of offsets) f.set(x%d,(f.get(x%d)||0)+1);
    const p=[...f.values()].map(x=>x/offsets.length);
    const z=-Math.log2(Math.max(...p));
    if(z===0) continue;
    const h=-p.reduce((a,b)=>a+b*Math.log2(b),0);
    if(h/z>best){best=h/z;bestMod=d;}
  }
  assert(ds.size===49 && bestMod===17 && Math.abs(best-1.5)<1e-12,"all modulus example");
  return {localChecks,crossedChecks,testedCollidingModuli:ds.size,bestRatio:best,bestMod};
}
if(typeof process!=="undefined") console.log(verifyCongruenceCore());
