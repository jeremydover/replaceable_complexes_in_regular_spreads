/* Simple search for consonant symmetric differences of nests. Loops through base nests, then the target rep is just used to determine the isomorphism type of the second nest. It is orbited, and we take one rep from each orbit to test the consonance condition against.*/

load "library/convert-format.m";
SetColumns(0);
compact:=func<seq | &cat Split(Sprint(seq), " \t\r\n")>; /*Thanks ChatGPT.*/

sdSearch:=function(q);
	srcN:=AssociativeArray();
	srcN[5]:= [<"0001",[1,0,1,0,0,1,3,1,0,0,1,0,4,3,1,0]>,/*q-1*/
	            <"0002",[0,2,3,1,2,0,1,0,3,1,1,0,0,0,1,0,0,2,1,0]>,/*mixed*/
				<"0003",[3,4,1,0,4,0,3,1,3,1,1,0,0,0,1,0,1,4,3,1]>,/*q*/
				<"0005",[4,3,1,0,0,2,1,0,1,0,1,0,1,4,1,0,0,0,1,0,4,2,1,0]>,/*q+1*/
				<"0006",[3,4,1,0,2,0,1,0,3,1,1,0,2,3,1,0,0,0,1,0,0,4,1,0]>];/*q+1*/
				
	srcN[7]:= [<"0001",[1,1,4,1,0,0,1,0,6,6,6,2,2,4,6,2,2,0,6,2]>,/*mixed*/
	            <"0002",[0,0,1,0,2,0,6,2,0,3,1,0,0,5,1,0,5,3,6,2]>,/*mixed*/
				<"0003",[5,6,6,2,1,1,4,1,0,0,1,0,4,1,1,0,2,0,6,2,2,3,4,1]>,/*q-1*/
				<"0005",[0,0,1,0,2,0,6,2,2,5,6,2,0,1,1,0,5,1,6,2,5,3,6,2]>,/*q-1*/
				<"0006",[2,4,6,2,0,0,1,0,4,4,1,0,2,0,6,2,2,6,4,1,2,5,4,1]>,/*mixed*/
				<"0009",[3,5,1,0,3,1,4,1,0,0,1,0,2,5,4,1,2,0,6,2,0,3,1,0,1,3,1,0]>,/*q*/
				<"0011",[3,4,6,2,1,4,6,2,0,0,1,0,2,5,4,1,4,3,4,1,2,0,6,2,1,6,1,0]>,/*mixed*/
				<"0021",[4,2,6,2,6,2,6,2,0,0,1,0,5,5,4,1,5,0,1,0,2,4,6,2,6,4,6,2,2,5,4,1]>,/*q+1*/
				<"0025",[6,3,4,1,0,0,1,0,4,1,1,0,6,4,1,0,2,0,6,2,4,4,4,1,2,3,4,1,0,1,6,2]>,/*q+1*/
				<"0031",[1,1,6,2,2,2,4,1,1,1,1,0,0,0,1,0,6,6,4,1,4,4,6,2,0,0,6,2,4,4,4,1]>];/*q+1*/
				
	srcN[9]:= [<"0001",[0,1,1,1,1,0,0,1,1,2,1,2,1,1,1,1,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1,0,1,1,0,0,0]>,/*mixed*/
	            <"0003",[1,0,2,2,1,1,1,1,0,0,1,1,1,1,1,1,1,1,0,0,1,1,1,1,0,0,0,0,1,0,0,0,2,1,2,0,0,0,1,0,0,1,0,0,1,0,0,1,2,2,2,0,0,0,1,0]>,/*mixed*/
				<"0005",[0,0,1,0,1,0,0,0,1,1,0,0,1,0,0,1,1,1,0,2,1,0,0,0,2,2,2,1,1,1,1,1,1,1,0,2,1,0,0,1,2,2,2,0,0,0,1,0,0,0,0,0,1,0,0,0,2,2,0,0,1,0,0,0]>,/*mixed*/
				<"0006",[0,1,1,0,1,0,0,1,1,2,0,1,1,1,1,1,2,0,1,2,1,0,0,1,0,2,0,0,1,1,1,1,2,2,1,1,0,0,1,0,0,0,0,0,1,0,0,0,1,1,1,0,1,0,0,0,1,2,2,0,1,0,0,1]>,/*q-1*/
				<"0009",[1,1,0,0,0,0,1,0,0,0,2,1,1,1,1,1,1,1,2,0,0,0,1,0,0,0,0,0,1,0,0,0,2,0,1,0,0,0,1,0,2,1,0,2,1,0,0,0,2,1,0,1,1,0,0,1,0,0,1,1,1,1,1,1]>,/*q-1*/
				<"0023",[0,1,0,2,1,0,0,0,2,0,0,1,0,0,1,0,1,0,0,0,1,1,1,1,1,2,2,2,1,0,0,1,2,1,2,1,0,0,1,0,1,2,1,1,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,2,1,0,0,1,2,1,0,0,0,0,1,0]>,/*q*/
				<"0061",[1,1,1,1,1,0,0,1,2,1,1,1,1,0,0,0,1,2,0,1,0,0,1,0,0,1,2,1,1,1,1,1,1,0,0,2,1,0,0,0,0,0,0,2,0,0,1,0,1,2,1,2,1,0,0,0,2,0,2,2,1,1,1,1,2,1,1,0,1,0,0,1,0,0,0,0,1,0,0,0]>,/*q+1*/
				<"0062",[0,0,0,0,0,0,1,0,2,0,0,1,1,0,0,0,2,2,0,1,1,0,0,1,0,1,0,0,1,0,0,1,2,0,0,1,0,0,1,0,1,1,0,2,1,1,1,1,2,2,0,1,1,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,2,0,2,1,1,1,1]>];/*q+1*/
				
	srcN[11]:=[<"0001",[3,9,9,4,0,4,5,4,2,1,4,5,8,2,1,0,2,4,1,0,5,6,5,4,6,0,9,4]>,/*mixed*/
	            <"0002",[9,9,1,2,5,8,1,2,8,9,3,10,6,8,3,10,0,4,3,10,3,2,3,10,7,3,0,1]>,/*mixed*/
				<"0005",[5,5,1,0,10,2,9,4,2,1,4,5,3,2,1,0,9,0,1,0,3,9,9,4,10,6,2,10,6,9,5,4]>,/*mixed*/
				<"0010",[3,9,9,4,0,5,9,4,5,5,1,0,8,2,1,0,6,0,4,5,1,6,1,0,1,5,9,4,3,8,2,10,4,3,1,0]>,/*mixed*/
				<"0014",[7,8,5,4,5,2,4,5,4,6,4,5,9,1,5,4,5,6,2,10,10,3,4,5,9,4,1,0,3,9,9,4,0,8,5,4]>,/*mixed*/
				<"0017",[7,6,5,4,8,1,2,10,5,2,9,4,8,9,2,10,5,3,9,4,3,10,2,10,6,3,4,5,6,0,4,5,6,7,2,10]>,/*mixed*/
				<"0024",[7,9,1,0,4,6,4,5,1,8,2,10,1,1,1,0,2,2,2,10,7,6,2,10,0,4,2,10,8,1,9,4,3,9,9,4,8,4,4,5]>,/*q-1*/
				<"0032",[4,6,3,10,9,9,3,3,10,3,2,9,9,9,2,9,3,1,3,10,4,6,0,1,1,2,1,2,6,5,1,2,8,4,2,9,3,1,0,1]>,/*q-1*/
				<"0052",[9,8,1,2,2,0,2,9,9,8,3,10,5,5,0,1,7,1,1,2,2,0,3,10,8,10,1,2,6,3,3,10,6,3,1,2,10,6,0,1]>,/*q-1*/
				<"0071",[3,9,9,4,8,7,4,5,6,3,4,5,2,4,2,10,3,3,9,4,2,10,2,10,8,6,4,5,9,7,1,0,10,10,5,4,9,4,1,0]>,/*q-1*/
				<"0074",[9,9,1,2,8,5,0,1,4,0,3,3,7,2,1,2,5,4,1,2,7,1,3,3,4,9,0,1,2,3,3,10,0,5,1,2,7,3,0,1]>,/*q-1*/
				<"0124",[7,5,9,4,8,4,1,0,8,4,9,4,0,1,1,0,4,8,9,4,4,8,2,10,7,5,2,10,3,9,1,0,3,9,9,4,6,6,4,5,5,7,4,5]>,/*q*/
				<"0280",[4,9,3,3,6,6,1,2,10,4,3,3,0,1,2,9,1,7,0,1,4,10,0,1,10,8,0,1,6,7,2,9,9,9,1,2,9,6,3,10,0,8,3,10,1,10,0,1]>,/*q+1*/
				<"0306",[6,6,2,10,2,3,2,10,5,0,2,10,7,8,5,4,0,9,9,4,0,4,5,4,1,0,2,10,9,9,4,5,5,3,9,4,9,8,1,0,2,6,9,4,7,2,9,4]>,/*q+1*/
				<"0428",[2,4,9,4,4,10,9,4,0,3,9,4,1,4,9,4,8,2,9,4,8,10,9,4,2,9,9,4,3,2,9,4,7,0,9,4,7,3,9,4,3,9,9,4,1,0,9,4]>,/*q+1*/
				<"0454",[7,10,4,5,0,10,5,4,2,1,4,5,7,5,5,4,1,1,9,4,0,2,4,5,2,4,5,4,1,2,9,4,10,5,9,4,6,4,4,5,3,9,9,4,6,9,5,4]>,/*q+1*/
				<"0521",[2,2,9,4,1,9,9,4,10,6,9,4,10,4,9,4,8,2,9,4,6,6,9,4,7,8,9,4,1,8,9,4,6,1,9,4,3,4,9,4,8,1,9,4,3,9,9,4]>];/*q+1*/

	F<w>:=GF(q^2);
	V:=VectorSpace(F,2);
	M,chi:=VectorSpace(F,PrimeField(F));
	G,psi:=PGammaL(V);
	C:={Position(psi,V![1,f]):f in F|f^(q+1) eq 1};
	circles:=Orbit(G,C);
	Y:=GSet(G,circles);
	circleReps:=[<lambda,w^i>:lambda in F,i in {0..q-2}];
	circlePoints:=[{Position(psi,V![1,circleReps[i][1]+f*circleReps[i][2]]):f in F|f^(q+1) eq 1}:i in [1..#circleReps]];
	
	findLS:=AssociativeArray();
	for lambda in F do
		for s in {w^i:i in {0..q-2}} do
			findLS[{lambda+s*x:x in F|x^(q+1) eq 1}]:=<lambda,s>;
		end for;
	end for;

	convertNests:=function(n);
		s:=Seqset(convertReguliSerializedToLambdaS(chi,n));
		return {circlePoints[Position(circleReps,x)]:x in s};
	end function;
	
	reformatNest:=function(C);
		seq:=[];
		for x in C do
			seq cat:= ElementToSequence(chi(x[1])) cat ElementToSequence(chi(x[2]));
		end for;
		return seq;
	end function;

	areConsonant:=function(n1,n2);
		return (&join n1 meet &join n2) eq &join (n1 meet n2);
	end function;

	out:=[];
	for i in [1..#srcN[q]] do
		for j in [i..#srcN[q]] do
			baseNest:=srcN[q][i][2];
			targetRep:=srcN[q][j][2];

			base:=convertNests(baseNest);
			target:=convertNests(targetRep);

			H:=Stabilizer(G,Y,base);
			allCand:=Orbit(G,Y,target);
			allCandG:=GSet(G,Y,allCand);
			O:=Orbits(H,allCandG);
			cand:=[Rep(o):o in O|Rep(o) ne base];

			U:=&join base;

			nests:=[];
			for c in cand do
				if areConsonant(base,c) then 
					Append(~nests,c);
				end if;
			end for;
		
			/* Isomorphism sort for nests. Only an issue if both nests are the same type, as an isomorphism might exchange the two nests. Otherwise the orbit selection handles isomorphism for us. */
			if i eq j then
				n1:=[];
				for k in [1..#nests] do
					if not(exists{x:x in n1|IsConjugate(G,Y,base sdiff nests[k],base sdiff x)}) then Append(~n1,nests[k]); end if;
				end for;
				nests:=n1;
			end if;

			/*Now print out results*/
			serial:=1;
			for n in nests do
				if #(base sdiff n) eq #base + #n then continue; end if;	/*Union of disjoint nests, already covered elsewhere.*/
				infinity:=Position(psi,V![0,1]);
				f,ok:=findPivot(chi,{psi[x][2]:x in Exclude((&join base) join (&join n),infinity)});
				C1:={};
				for c in base do
					Include(~C1,findLS[{f(psi[x][2]):x in c}]);
				end for;
				C2:={};
				for c in n do
					if infinity in c then
						ct:={f(psi[x][2]):x in c|x ne infinity} join {ok};
					else
						ct:={f(psi[x][2]):x in c};
					end if;
					ct:=findLS[ct];
					Include(~C2,ct);
				end for;
				myID:=Sprintf("%o-%o-%o-%o",q,srcN[q][i][1],srcN[q][j][1],serial);
				printf "tabs[\"%o\"]:=<%o,%o,%o>;\n",myID,q,compact(reformatNest(C1)),compact(reformatNest(C2));
				Append(~out,<myID,C1 sdiff C2>);
				serial +:= 1;
			end for;
		end for;
	end for;
	return out;
end function;