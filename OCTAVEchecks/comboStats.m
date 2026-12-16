clc
clear
close all

##
##Ss=2:4;%1:5;
##CardsDrawns=1:30;%1:92;
##for t=1:numel(CardsDrawns)
##  for s=1:numel(Ss)
##    Pcombo(t,s)=nchoosek(99-Ss(s),CardsDrawns(t)-Ss(s))/nchoosek(99,CardsDrawns(t));
##  endfor
##endfor
##
##figure
####contour(CardsDrawns,Ss,Pcombo'*100,[2.^(0:6) 100],'ShowCardsDrawnext','on')
##contour(CardsDrawns,Ss,Pcombo'*100,[1:20],'ShowCardsDrawnext','on')


%P=@(C,CardsDrawn,DeckSize) prod(C)*nchoosek(DeckSize-numel(C),CardsDrawn-numel(C))/nchoosek(DeckSize,CardsDrawn)
%P=@(C,CardsDrawn,DeckSize) prod(C)*nchoosek(DeckSize-sum(C),CardsDrawn-numel(C))/nchoosek(DeckSize,CardsDrawn)
##P=@(C,CardsDrawn,DeckSize) prod(C./(DeckSize:-1:DeckSize-numel(C)+1));
##P=@(C,CardsDrawn,DeckSize) prod(C)*nchoosek(DeckSize-numel(C),CardsDrawn-numel(C))/nchoosek(DeckSize,CardsDrawn)
##P=@(C,CardsDrawn,DeckSize) 1-prod(1-C ./(DeckSize-cumsum([0 C(1:end-1)])))
P=@(C,CardsDrawn,DeckSize) prod(C)*nchoosek(DeckSize-numel(C),CardsDrawn-numel(C))/nchoosek(DeckSize,CardsDrawn)

CardsDrawn=7;
DeckSize=52;


trials=100000;
rand("seed",3);
hands=zeros(trials,CardsDrawn);
for t=1:trials
  cs=1:DeckSize;
  for c=1:CardsDrawn
    d=randi(DeckSize-c+1);
    hands(t,c)=cs(d);
    cs(d)=[];
  endfor
endfor
##hands

C=[4 3];Cv=[{[1 2 3 4]} {[1 2 3 4]}]
[Pest(C,hands) Pest2(Cv,hands) P(C,CardsDrawn,DeckSize)]
C=[4 3 2];
[Pest(C,hands) Pest2(Cv,hands) P(C,CardsDrawn,DeckSize)]
C=[4 3 2 1];
[Pest(C,hands) Pest2(Cv,hands) P(C,CardsDrawn,DeckSize)]
