// Exact checks of the Round XXI finite-endpoint arithmetic; Node.js.
"use strict";
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function f(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
function plus([a,b],[c,d]){return f(a*d+b*c,b*d)} function times([a,b],[c,d]){return f(a*c,b*d)}
function minus(a,[c,d]){return plus(a,[-c,d])} function cmp([a,b],[c,d]){return a*d-b*c}
let tau=f(79,500000),a=f(5),j=2;for(let i=1;i<=9;i++){a=plus(plus(f(9,2),times(f(1,4),a)),times(i===1?f(1,2):f(3,4),tau));j=4*(j+1)}
let endpoint=f(900023,150000);
if(j!==873812||cmp(a,endpoint)<=0n)throw Error("low c2 branch");
let closed=minus(plus(f(6),tau),times(f(1,4n**9n),plus(f(1),times(f(2),tau))));
if(cmp(a,closed)!==0n)throw Error("nine-step recurrence");
if(133n**50n>=2n**353n)throw Error("rational log2 upper bound");
let mExp=minus(f(1),times(f(1761,2),tau));
let hi=plus(plus(f(1),times(f(1,2),mExp)),times(f(67,2),minus(mExp,times(times(f(640),f(353,50)),tau))));
if(cmp(hi,f(635,100))<=0n)throw Error("high c2 branch");
console.log("PASS m=900023: low exponent "+a.join("/")+" > "+ endpoint.join("/") + "; high exponent > "+hi.join("/"));