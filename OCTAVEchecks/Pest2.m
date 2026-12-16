function P=Pest2(C,hands) 
trials=size(hands,1);
V=ones(size(hands,1),1);
for c=1:numel(C)
  found=0*V;
  for trial=1:numel(found)
    for t=C{c}
      found(trial)=found(trial) | any(hands(trial,:)==t,1);
      if found(trial)
        
        endif
      endif
    end
  end
  V=V&found;
endfor 
P=sum(V)/trials;