(* Exact Wolfram finite sanity check; compare true both-coordinate and left-only counts. *)
Print[Module[{bits,labels,collision},bits=Tuples[{0,1},2]; labels=({(4*5^(1+#[[1]]+2 #[[2]]))/3^(#[[1]]+4 #[[2]]),(4*5^(1+#[[1]]+2 #[[2]])+1)/(7^#[[1]] 11^#[[2]])}& /@ bits); collision[a_,m_]:=Total[(Last[#]^2&)/@Tally[Times@@@Tuples[a,m]]]; Table[{m,collision[labels,m],collision[labels[[All,1]],m],4^(2m)},{m,{2,3}}]]];
(* Output: {{2,28,36,256},{3,256,400,4096}} *)
