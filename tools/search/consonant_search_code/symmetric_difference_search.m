/* Simple search for single, double and triple tabs (though will find higher intersections if possible). Picks a base chain, then the target rep is just used to determine the isomorphism type. It is orbited, and we take one rep from each orbit to test the consonance condition against. Set q, baseNest, and targetRep below; they take the format as given in webs.jsonl.*/
q:=;
load "library/web-discovery.m";
F<w>:=GF(q^2);
V:=VectorSpace(F,2);
M,chi:=VectorSpace(F,PrimeField(F));
phi:=buildFieldStructures(q,2);
G,psi:=PGammaL(V);
C:={Position(psi,V![1,f]):f in F|f^(q+1) eq 1};
circles:=Orbit(G,C);
Y:=GSet(G,circles);
circleReps:=[<lambda,w^i>:lambda in F,i in {0..q-2}];
circlePoints:=[{Position(psi,V![1,circleReps[i][1]+f*circleReps[i][2]]):f in F|f^(q+1) eq 1}:i in [1..#circleReps]];

/* Enter these in serialized form as in dataset, will convert */
baseNest:=;
targetRep:=;

convertNests:=function(n);
	s:=Seqset(convertReguliSerializedToLambdaS(phi,&cat n));
	return {circlePoints[Position(circleReps,x)]:x in s};
end function;

base:=convertNests(baseNest);
target:=convertNests(targetRep);

H:=Stabilizer(G,Y,base);
allCand:=Orbit(G,Y,target);
allCandG:=GSet(G,Y,allCand);
O:=Orbits(H,allCandG);
cand:=[Rep(o):o in O|Rep(o) ne base];

U:=&join base;
isConsonant:=function(n);
	return (U meet &join n) eq &join (base meet n);
end function;

nests:=[];
for c in cand do
	if isConsonant(c) then 
		Append(~nests,c);
	end if;
end for;

findLS:=AssociativeArray();
for lambda in F do
	for s in {w^i:i in {0..q-2}} do
		findLS[{lambda+s*x:x in F|x^(q+1) eq 1}]:=<lambda,s>;
	end for;
end for;

reformatChain:=function(C);
	seq:=[];
	for x in C do
		seq cat:= ElementToSequence(chi(x[1])) cat ElementToSequence(chi(x[2]));
	end for;
	return seq;
end function;


/* Isomorphism sort for chains. */
for n in nests do
	print "=================================================";
	print n;
	if #(base sdiff n) eq #base + #n then
		print "Nests are disjoint...not a tab.";
		continue;
	end if;
	infinity:=Position(psi,V![0,1]);
	f,ok:=findPivot(phi,{psi[x][2]:x in (&join base) join (&join n)});
	C1:={};
	for c in base do
		Include(~C1,findLS[{f(psi[x][2]):x in c}]);
	end for;
	print "Chain 1: ",reformatChain(C1);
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
	print "Chain 2: ",reformatChain(C2);
	flag,kind:=IdentifyWeb(C1 sdiff C2);
	print kind;
	print "Intersection size: ",#(base meet n);
end for;

/* For cross-tabs, the base is a single tab of chains, then our target is another chain. However, so we can run the search as before, but we need to take an extra step to make sure the intersection with each of the two initial chains is correct. */

q:=11;
load "library/web-discovery.m";
F<w>:=GF(q^2);
V:=VectorSpace(F,2);
M,chi:=VectorSpace(F,PrimeField(F));
phi:=buildFieldStructures(q,2);
G,psi:=PGammaL(V);
C:={Position(psi,V![1,f]):f in F|f^(q+1) eq 1};
circles:=Orbit(G,C);
Y:=GSet(G,circles);
circleReps:=[<lambda,w^i>:lambda in F,i in {0..q-2}];
circlePoints:=[{Position(psi,V![1,circleReps[i][1]+f*circleReps[i][2]]):f in F|f^(q+1) eq 1}:i in [1..#circleReps]];

/* Enter these in serialized form as in dataset, will convert */

baseNest1:=[[7,10,3,10],[8,7,2,9],[0,1,0,1],[1,1,2,9],[6,1,3,3],[9,6,2,9],[4,6,0,1]];
baseNest2:=[[9,6,3,10],[4,5,3,10],[1,2,2,9],[4,3,2,9],[1,0,3,10],[7,10,3,10],[8,8,0,1]];
baseNest:=SetToSequence(SequenceToSet(baseNest1) sdiff SequenceToSet(baseNest2));
targetRep:=[[7,10,3,10],[8,7,2,9],[0,1,0,1],[1,1,2,9],[6,1,3,3],[9,6,2,9],[4,6,0,1]];

convertNests:=function(n);
	s:=Seqset(convertReguliSerializedToLambdaS(phi,&cat n));
	return {circlePoints[Position(circleReps,x)]:x in s};
end function;

base:=convertNests(baseNest);
base1:=convertNests(baseNest1);
base2:=convertNests(baseNest2);
target:=convertNests(targetRep);

H:=Stabilizer(G,Y,base);
allCand:=Orbit(G,Y,target);
allCandG:=GSet(G,Y,allCand);
O:=Orbits(H,allCandG);
cand:=[Rep(o):o in O|Rep(o) ne base];

U:=&join base;
isConsonant:=function(n);
	return (U meet &join n) eq &join (base meet n);
end function;

nests:=[];
for c in cand do
	if isConsonant(c) and #(base1 meet c) eq 1 and #(base2 meet c) eq 1 then
		Append(~nests,c);
	end if;
end for;

findLS:=AssociativeArray();
for lambda in F do
	for s in {w^i:i in {0..q-2}} do
		findLS[{lambda+s*x:x in F|x^(q+1) eq 1}]:=<lambda,s>;
	end for;
end for;

reformatChain:=function(C);
	seq:=[];
	for x in C do
		seq cat:= ElementToSequence(chi(x[1])) cat ElementToSequence(chi(x[2]));
	end for;
	return seq;
end function;


/* Isomorphism sort for chains. */
for n in nests do
	print "=================================================";
	print n;
	infinity:=Position(psi,V![0,1]);
	f,ok:=findPivot(phi,{psi[x][2]:x in (&join base) join (&join n)});
	C1:={};
	for c in base1 do
		Include(~C1,findLS[{f(psi[x][2]):x in c}]);
	end for;
	print "Chain 1: ",reformatChain(C1);
	C2:={};
	for c in base2 do
		Include(~C2,findLS[{f(psi[x][2]):x in c}]);
	end for;
	print "Chain 2: ",reformatChain(C2);
	C3:={};
	for c in n do
		if infinity in c then
			ct:={f(psi[x][2]):x in c|x ne infinity} join {ok};
		else
			ct:={f(psi[x][2]):x in c};
		end if;
		ct:=findLS[ct];
		Include(~C3,ct);
	end for;
	print "Chain 3: ",reformatChain(C3);
	flag,kind:=IdentifyWeb(C1 sdiff C2 sdiff C3);
	print kind;
	print "Nest size: ",#(base sdiff n);
end for;
