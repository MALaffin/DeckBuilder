function P=Pest(C,hands) 
trials=size(hands,1);
ts=cumsum(C);
L=0;
V=1;
for c=1:numel(C)
  V=V&any(L<hands&hands<=ts(c),2);
  L=ts(c);
endfor 
P=sum(V)/trials;