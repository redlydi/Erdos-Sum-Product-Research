// Deterministic regression of the two-scan likelihood identities. Run with node.
'use strict';
const check=(v,m)=>{if(!v)throw Error(m)};
const close=(x,y)=>Math.abs(x-y)<1e-8*(1+Math.abs(x)+Math.abs(y));
let pairs=0,steps=0,joint=0,imperfect=0,pools=0,markerHits=0,fixturePairs=0,fixtureMatched=0;
for(let m=2;m<=40;m++)for(let i=0;i<m;i++)for(let j=0;j<m;j++)for(let b=0;b<=1;b++)for(let c=0;c<=1;c++){
  const p=(i+j)%m; const obs=(which,idx,bit)=>which<m?Number(idx===which):bit;
  for(let k=0;k<=m;k++){const a=k, d=k<m?k:m+p;
    check(obs(a,i,b)===obs(d,i,b)&&obs(a,j,c)===obs(d,j,c),'marker');fixtureMatched++;}
  fixturePairs++;markerHits+=b*c;
}
const fixtures=[
  [1,2,3,4,6,8,9,10,12,15,16,18,24,27,30],
  [1,2,3,4,5,6,8,9,10,12,15,16,18,20,24,25,27,30,32,36],
  [5,10,15,20,25,30,40,45,50,60,75,80]
];
for(const A of fixtures) for(let policy=0;policy<13;policy++){
  const ps=[2,3,5], val=(x,p)=>{let v=0;while(x%p===0){x/=p;v++}return v};
  const bits=ps.map(p=>Math.max(1,Math.ceil(Math.log2(1+Math.max(...A.map(x=>val(x,p)))))));
  const f=(x,t)=>t<0?0:(val(x,ps[t>>3])>>(t%8))&1;
  const make=()=>({ix:[0,0,0],h:1,U:[A,A]});
  const next=(s)=>{const a=[0,1,2].filter(j=>s.ix[j]<bits[j]);if(!a.length)return -1;
    const j=a[s.h%a.length];return 8*j+s.ix[j]};
  const adv=(s,t,x,y,side)=>{s.ix[t>>3]++;const bx=f(x,t),by=f(y,t);
    s.h=(s.h*13+t+7*by+(side?19*bx:0)+policy)%101;
    s.U=[s.U[0].filter(v=>f(v,t)===bx),s.U[1].filter(v=>f(v,t)===by)]};
  const dist=(U,t)=>{let u=0,v=0;for(const x of U[0])u+=f(x,t);
    for(const y of U[1])v+=f(y,t);u/=U[0].length;v/=U[1].length;
    return [(1-u)*(1-v),(1-u)*v,u*(1-v),u*v]};
  let M0=0,M1=0;
  for(const x of A)for(const y of A){const S=make(),T=make();let G=[A,A],ktime=0,hG=policy;
    let ds=0,dt=0,ls=0,lt=0,hs=0,ht=0,info=0;
    for(;;){let a=next(S),b=next(T);if(a<0&&b<0)break;
      if(a>=0&&b>=0){const mode=(hG+ktime)%5;if(mode===0)b=-1;if(mode===1)a=-1;}
      const ai=2*f(x,a)+f(y,a),bi=2*f(x,b)+f(y,b);
      const as=dist(S.U,a),bt=dist(T.U,b),ag=dist(G,a),bg=dist(G,b);
      const G1=G.map((side,j)=>side.filter(v=>f(v,a)===((ai>>(1-j))&1)&&f(v,b)===((bi>>(1-j))&1)));
      const q=G1[0].length*G1[1].length/(G[0].length*G[1].length);
      ds+=Math.log(ag[ai]/q);dt+=Math.log(bg[bi]/q);
      ls+=Math.log(ag[ai]/as[ai]);lt+=Math.log(bg[bi]/bt[bi]);
      const aff=(u,v)=>u.reduce((a,x,i)=>a+Math.sqrt(x*v[i]),0);
      hs-=Math.log(aff(ag,as));ht-=Math.log(aff(bg,bt));
      info+=Math.log(q/(ag[ai]*bg[bi]));
      if(a>=0&&b>=0){joint++;if(q<ag[ai]-1e-10||q<bg[bi]-1e-10)imperfect++;}
      if(a>=0)adv(S,a,x,y,0);if(b>=0)adv(T,b,x,y,1);
      G=G1;hG=(hG*11+ai+17*bi+a+3*b+17)%103;ktime++;steps++;
    }
    check(G[0].length*G[1].length===1,'unresolved');check(close(ds,ls)&&close(dt,lt),'telescoping');
    check(close(ds+dt,2*Math.log(A.length)-info),'pointwise mutual information');
    M0+=Math.exp(hs-ds/2);M1+=Math.exp(ht-dt/2);pairs++;
  }
  check(close(M0,A.length**2)&&close(M1,A.length**2),'terminal Hellinger martingales');pools++;
}
console.log(JSON.stringify({fixturePairs,fixtureMatched,markerHits,pools,pairs,steps,joint,imperfect}));