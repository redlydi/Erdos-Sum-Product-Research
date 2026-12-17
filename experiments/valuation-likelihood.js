// Run with Node.js. Finite exact checks of residue shifts and likelihood
// normalization; these do not replace the asymptotic proof.
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function frac(a,b){let g=gcd(a,b);return[a/g,b/g]}
function add([a,b],[c,d]){return frac(a*d+b*c,b*d)}
function mul([a,b],[c,d]){return frac(a*c,b*d)}
function prob(samples,z,p,j){
  const a=p**j,b=a*p;
  return frac(BigInt(samples.filter(s=>s%b===z%b).length),
              BigInt(samples.filter(s=>s%a===z%a).length));
}
function shifted(S,y,p){
  let t=0;while(y%p===0){t++;y/=p}return S.map(i=>i+t);
}
const sets=[
  [1,2,4,8,16,32,64],[1,3,5,7,9,11,13,15],
  [2,6,9,12,24,27,35,48],[9,27,49,81,125,343,625]
];
let tests=0;
for(const A of sets){
  const Z=A.flatMap(x=>A.map(y=>x*y));
  for(const p of [2,3,5,7,11]) for(const y of A){
    const Y=A.map(x=>x*y);
    for(let mask=0;mask<32;mask++){
      const S=[0,1,2,3,4].filter(i=>mask>>i&1),T=shifted(S,y,p);
      let total=[0n,1n];
      for(const x of A){
        const z=x*y;let src=[1n,1n],dst=[1n,1n],M=[1n,1n];
        for(let i=0;i<S.length;i++){
          src=mul(src,prob(A,x,p,S[i]));
          const q=prob(Y,z,p,T[i]), r=prob(Z,z,p,T[i]);
          dst=mul(dst,q);M=mul(M,mul(r,[q[1],q[0]]));
        }
        if(src[0]!==dst[0]||src[1]!==dst[1])throw new Error("shift failed");
        total=add(total,M);
      }
      if(total[0]>BigInt(A.length)*total[1])throw new Error("mean failed");
      tests++;
    }
  }
}
console.log("Exact rational audits: "+tests+" shift/likelihood cases passed.");
