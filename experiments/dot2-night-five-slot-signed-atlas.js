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
const E=[[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]];
const M=[
 [],
 [[0,"01235","01234"],null,[1,"01236","01234"]],
 [null,[0,"01234","01235"],[0,"01236","01234"]],
 [[0,"01235","01245"],[0,"01245","01235"],[0,"01245","01235"]],
 [[0,"01347","01234"],[1,"01346","01345"],null],
 [[0,"01236","01234"],[0,"01236","01234"],[0,"01236","01234"]],
 [[0,"01234","12345"],[0,"01247","01235"],[0,"01245","01235"]],
 [[0,"01234","12345"],[0,"01236","01234"],[0,"01236","01234"]]
];
function minor(e,rev,z,rs,cs){const a=matrix(E[e],rev,z);return determinant([...rs].map(i=>[...cs].map(j=>a[i][j])));}
let mono=0;
for(let z=1;z<=7;z++)for(let e=0;e<3;e++)if(M[z][e]){
 const [rv,rs,cs]=M[z][e], d=minor(e,rv,z,rs,cs);
 if(Object.keys(d).length!==1)throw Error(JSON.stringify([z,e,d]));
 mono++;
}
if(mono!==18)throw Error("unexpected atlas count");
const residuals=[
 [1,1,"01235","01245","01247"],
 [2,0,"01234","01235","01237"],
 [4,2,"01235","01245","01247"]
].map(([z,e,cs,a,b])=>[minor(e,0,z,a,cs),minor(e,0,z,b,cs)]);
const result=JSON.stringify({mono,residuals});
if(result!=="{\"mono\":18,\"residuals\":[[{\"PQRRb\":-1,\"PQRbb\":1},{\"PPRTb\":1,\"PPRab\":-1}],[{\"QRRRa\":-1,\"RRRab\":1},{\"PRTTb\":1,\"RTTab\":-1}],[{\"QQTTab\":1,\"QRTTab\":-1},{\"PQRTaa\":1,\"QRTTaa\":-1}]]}") throw Error(result);
console.log(result);