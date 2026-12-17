// Run with node; every calculation is exact signed integer arithmetic.
// A=a,b, forward primary=P,Q, reverse secondary=T,R.
const idx=t=>(t%3+3)%3;
function matrix(E,rev) {
 const Y=rev?["b","-1","-a"]:["1","0","-1"], U=rev?["1","-1","0"]:["b","-a","-1"];
 const rows=[];
 for(let d=0;d<3;d++) for(let t=0;t<3;t++){
  const w=E[3]*(E[2]*d-t),row=Array(6).fill("0");
  for(let r=0;r<3;r++) {
    row[idx(w+r)]=times(Y[idx(t+r)],["1","0","-1"][r],["R","-1","-T"][idx(r-d)]);
    row[3+idx(w+r)]=times(U[idx(t+r)],["Q","-P","-1"][r],["1","-1","0"][idx(r-d)]);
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
const cases=[
 [[1,1,-1,-1],true,[0,2,3,4,5],[[0,1,3,4,6],[1,2,3,4,8]]],
 [[1,-1,1,-1],false,[0,1,2,3,4],[[0,2,4,5,7],[1,2,3,4,8]]],
 [[1,-1,-1,1],false,[0,1,2,3,4],[[0,1,2,7,8],[1,4,5,7,8]],[]]
];
const got=cases.map(([E,rev,cols,rs])=>rs.map(ids=>determinant(ids.map(i=>cols.map(j=>matrix(E,rev)[i][j])))));
const expected=[[{"PQTbb":1,"QQQTa":-1},{"PPQRT":-1,"PRTab":1}],[{"PRRRa":-1,"PRTbb":1},{"PQRT":1,"PQab":-1}],[{"PRRRa":-1,"QQRTa":1},{"PQTab":-1,"RTTab":1}]];
if(JSON.stringify(got)!==JSON.stringify(expected)) throw Error(JSON.stringify(got));
console.log(JSON.stringify(got));
