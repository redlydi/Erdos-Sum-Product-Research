// Run with node; every calculation is exact signed integer arithmetic.
// A=a,b, forward primary=P,Q, reverse secondary=T,R.
const idx=t=>(t%3+3)%3;
function matrix(E,rev,z=0) {
 const Y=z&4?(rev?["a","-ab","-b"]:["0","1","0"]):(rev?["b","-1","-a"]:["1","0","-1"]);
 const U=z&4?(rev?["0","0","1"]:["a","-b","-ab"]):(rev?["1","-1","0"]:["b","-a","-1"]);
 const F=z&1?["0","1","0"]:["1","0","-1"], G=z&2?["0","0","1"]:["1","-1","0"];
 const H=z&1?["P","-Q","-PQ"]:["Q","-P","-1"], K=z&2?["T","-TR","-R"]:["R","-1","-T"];
 const rows=[];
 for(let d=0;d<3;d++) for(let t=0;t<3;t++){
  const w=E[3]*(E[2]*d-t),row=Array(6).fill("0");
  for(let r=0;r<3;r++) {
    row[idx(w+r)]=times(Y[idx(t+r)],F[r],K[idx(r-d)]);
    row[3+idx(w+r)]=times(U[idx(t+r)],H[r],G[idx(r-d)]);
  }
  rows.push(row);
 }return rows;
}
function times(...v) {
 if(v.includes("0"))return "0";
 const out=v.join("").replace(/[-1]/g,"").split("").sort().join("");
 return (v.filter(x=>x.startsWith("-")).length%2?"-":"")+(out||"1");
}
function determinant(A) {
 const out={};
 function f(i,mask,sign,v){
  if(i===A.length){let k=v.split("").sort().join("");out[k]=(out[k]||0)+sign;return;}
  for(let j=0;j<A.length;j++){
   let x=A[i][j];if((mask>>j&1)||x==="0")continue;
   let d=0;
   for(let q=j+1;q<A.length;q++)d^=mask>>q&1;
   f(i+1,mask|1<<j,sign*(d^Number(x.startsWith("-"))?-1:1),v+x.replace(/[-1]/g,""));
  }
 }
 f(0,0,1,"");return Object.fromEntries(Object.entries(out).filter(([,v])=>v).sort());
}
const E=[[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1],[1,0,1,1]];
function minor(e,rev,z,rs,cs){const a=matrix(E[e],rev,z);return determinant([...rs].map(i=>[...cs].map(j=>a[i][j])));}
const rank4=[[0,1,0,"0134","0234"],[1,0,0,"0134","0123"],[2,0,0,"0123","0123"],[1,0,1,"0124","0123"],[0,0,2,"0123","0123"],[2,0,4,"0124","0123"]].map(x=>minor(...x));
const fused=[[3,0,1,"01234","01234"],[3,0,3,"01234","01245"],[3,0,5,"01236","01234"],[3,0,7,"01235","12345"]].map(x=>minor(...x));
const add=(W,sg,mon)=>{W[mon]=(W[mon]||0)+sg;};
function modOmega(m){return [[1,0],[0,1],[-1,-1]][idx(m)];}
function polars(p,q,inv,rev){
  let y=inv?["0","1","0"]:["1","0","-1"];
  let u=inv?[p,"-"+q,"-"+p+q]:[q,"-"+p,"-1"];
  return rev?[[u[0],u[2],u[1]],[y[0],y[2],y[1]]]:[y,u];
}
function fourier(z,rev,h,d,bar){
  const A=polars("a","b",z&4,rev),J=polars("P","Q",z&1,0),L=polars("T","R",z&2,1);
  function term(i,r,shore){
   return times(A[shore][idx(bar*i+h+r)],J[shore][r],L[shore][idx(r-i)]);
  }
  let out=[{},{}];
  for(let r=0;r<3;r++)for(let s=0;s<3;s++)for(let shore=0;shore<2;shore++){
    let t=times(term(d,r,shore),term(d+1,s,1-shore));
    if(t==="0")continue;
    const omega=modOmega(r+s),sg=(shore?-1:1)*(t.startsWith("-")?-1:1);
    omega.forEach((v,j)=>{if(v)add(out[j],v*sg,t.replace(/[-1]/g,""));});
  }
  return out.map(v=>Object.fromEntries(Object.entries(v).filter(([,n])=>n).sort()));
}
const neutral0=[fourier(0,0,0,1,1)[0],fourier(0,0,1,0,1)[1],fourier(0,1,0,1,1)[0],fourier(0,1,2,0,1)[1]];
const neutral=[0,1,0,0,0,0,0].map((rv,i)=>fourier(i+1,rv,0,0,1)[[0,1,0,0,1,0,1][i]]);
const neutralFused=[1,3,5,7].map((z,i)=>fourier(z,0,0,0,-1)[[0,0,1,1][i]]);
if([...rank4,...fused,...neutral,...neutralFused].some(v=>Object.keys(v).length!==1))throw Error("nonmonomial "+JSON.stringify({rank4,fused,neutral,neutralFused}));
console.log(JSON.stringify({rank4,fused,neutral0,neutral,neutralFused}));
function reduceTerm(v){const o={};for(const [k,n] of Object.entries(v))if(n)o[k]=n;return Object.fromEntries(Object.entries(o).sort());}
function plus(...a){const o={};for(const v of a)for(const [k,n] of Object.entries(v))add(o,n,k);return reduceTerm(o);}
function prod(a,b){const o={};for(const [k,m] of Object.entries(a))for(const [l,n] of Object.entries(b))add(o,m*n,(k+l).split("").sort().join(""));return reduceTerm(o);}
function neg(a){return Object.fromEntries(Object.entries(a).map(([k,n])=>[k,-n]));}
function pmul([a,b],[c,d]){return [plus(prod(a,c),neg(prod(b,d))),plus(prod(a,d),prod(b,c),neg(prod(b,d)))];}
const X=[{x:1},{y:1},{z:1}],one={"":1},P={xyz:1},Q=X.map(x=>plus(one,x)).reduce(prod);
const Y=X.map((x,r)=>prod(x,plus(one,X[idx(r+1)]))),U=X.map((x,r)=>prod(x,plus(one,X[idx(r-1)])));
const l=pmul([neg(plus(prod(P,Y[1]),Y[0])),neg(Y[0])],[plus(neg(prod(Q,U[2])),U[1]),U[1]]);
const r=pmul([neg(U[0]),neg(plus(prod(P,U[2]),U[0]))],[plus(neg(Y[2]),prod(Q,Y[1])),prod(Q,Y[1])]);
const got=l.map((v,j)=>plus(v,neg(r[j]))), exp=[prod({"":3},prod(P,Q)),prod({"":6},prod(P,Q))];
if(JSON.stringify(got)!==JSON.stringify(exp))throw Error("equal names "+JSON.stringify(got));
console.log(JSON.stringify({equalNames:"3 P Q + 6 P Q omega"}));