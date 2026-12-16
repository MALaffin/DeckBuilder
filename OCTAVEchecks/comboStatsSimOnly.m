clc
clear
close all

DeckSize=99;
turns=15;%long game 10;%reasonable number of turns from various websites
CardsDrawn=7+(turns-5)*2;%roughly how my decks can run

trials=10000;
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


%dragonhawk
disp('etb')
etbs0=11;
DragonHalkCmndr=1;
if DragonHalkCmndr
  etbs=[];
else
  etbs=etbs0;
endif
Pest([1 1 etbs etbs0-1],hands)%life chissel AND scyth of wretched AND commander (works with other etbs too)
Pest([1 1 etbs 15 14],hands)%curio AND gateway AND etb AND commander (works with other etbs too)
Pest([1 1 etbs],hands)%altar AND scyth of wretched AND commander (works with other etbs too)
Pest([1 1 1 etbs],hands)%altar AND deathmantle AND echos AND commander (works with other etbs too) ; comander timing needs to be carfull as legend

%Pest([6 5 2 1],hands)%planeswalkers

%Pest([13 12 1 1],hands)%planeswalkers & all 7 copy enchantments
%Pest([7 6 1 1],hands)%planeswalkers & extra triggers
planeswalkers3=2;
planeswalkers2=4;
planeswalkerDoubler=2;%doubling season and oath of tefferi
planeswalkers=planeswalkers3+planeswalkers2;
copyPermanents=1;%keep below 1/3 of proliferate1x
Pest([ planeswalkers planeswalkers-1 planeswalkers-2  planeswalkers-3  planeswalkers-4 1],hands)%planeswalkers & ichormoon
Pest([ planeswalkers planeswalkers-1 planeswalkers-2 planeswalkerDoubler 1],hands)%planeswalkers & doubler & ichormoon
Pest([ planeswalkers planeswalkers-1 1 1 1],hands)%(doubling season and oath) planeswalkers & ichormoon
Pest([ planeswalkers planeswalkers-1 1 copyPermanents 1],hands)%(doubling season and copies) planeswalkers & ichormoon
Proliferate2x=1;
Proliferate1x=3; %includes energy chamber
copyPermanents=max(copyPermanents,floor(Proliferate1x/2));%keep below 1/3 of proliferate1x
Proliferate2x=Proliferate2x+copyPermanents;
Proliferate1x=Proliferate1x+copyPermanents; %includes energy chamber
ChargeMovers=1;
SelfChargeMakers=3;
Pest([1 Proliferate2x Proliferate1x],hands)%magistrate and proliferate x2 & x1
Pest([1 Proliferate1x Proliferate1x-1 Proliferate1x-2],hands)%magistrate and proliferate x2 & x1
Pest([1 ChargeMovers SelfChargeMakers Proliferate1x Proliferate1x-1],hands)%magistrate and proliferate x2 & x1


%combat ~15 unblockable
disp('combat 1')
manaMakers=3
unblockables=6;%unblockable ... could go to 8 for another 2ish percent  %counting icingdeath, eventually all are tapped
Pest([unblockables 2 manaMakers],hands)

%combat
disp('combat 2')
unblockables=6;%unblockable need 1-3 more (quantity&quality)
manaMakers=3;%klauth mana works on spree (casting) costs
%equiment search for spell binder
Pest([unblockables 1 1],hands) %savage / spell binder
Pest([unblockables 1 1 manaMakers],hands) %train heist / spell binder / mana
Pest([unblockables 1 1 manaMakers],hands)% all out /  return / mana
Pest([unblockables 1 1 manaMakers],hands)% attack/die loop and return (uses critter mana)
Pest([unblockables 1 2 4],hands)% skitherix poison / double / another attack


%inferno
disp('inferno')
untapArtifactsOrCreatures=1;%will be 2 with momo's heist
untapArtifacts=1+untapArtifactsOrCreatures;
Pest([1 2],hands)%reiterate AND sevens AND setup
Pest([1 1],hands)%reiterate AND ironcrag7 (copy!=cast)
mana2=1;
mana3=2;
mana5=1;
mana7=1;
untapCreatures=6+untapArtifacts;
Pest([(mana2+mana3+mana5+mana7) 1 1 untapCreatures],hands)%spell mana AND dual casting AND free bracers AND untap
Pest([(mana3+mana5+mana7) 1 1 untapCreatures],hands)%spell mana AND dual casting AND 1 bracers AND untap
Pest([(mana5+mana7) 1 1 untapCreatures],hands)%spell mana AND dual casting AND 3 mantle AND untap
Pest([2 1 2 untapArtifacts],hands)%lotuses AND dual casting AND bracers AND untap
Pest([1 1 1 untapArtifacts],hands)%nyx lotus AND dual casting AND 3 mantle AND untap
%may want to ditch the mantle
%pryro mancer and cmdr may trigger deaths too

%timesifter
disp('timesifter')
exilerTurns=2; %decent marginal improvment at 3, not worth going past 6
Pest([1],hands)%doom ... return AND mirror AND sifter AND bigs
Pest([1 1 1+exilerTurns],hands)%return and mirror and sifter
%Pest([2 1],hands)%return and mindslaver

disp("extra turns supreme")
Pest([1],hands)%archmage assension (AND beacon of tomorrows)


disp("extra turns reborn")
Pest([1],hands)%planar portal (AND nexus of fate AND mirraris wake {to cast it regularly})


disp("infinit spirit dragons")
Pest([5 3 3],hands)%(cmdr +) damage AND indestructible AND damageWhen

disp("dragon factory")
additionals=8;%10 should be okay but could be 14 with prosperity likely more options to push this way up
users=4+7;%may move some of the dragons around
Pest([5 1 1 3 additionals+[0 -1 -2 -3] users],hands)%untap AND cast bounce AND 7 manna and mana AND use (black)
Pest([5 1 1 3 additionals+[0 -1 -2]],hands)%untap AND cast bounce AND 7 manna and mana AND use (red)
Pest([5 1 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND 7 manna and mana AND use (white)
Pest([5 1 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND 7 manna and mana AND use (blue)
Pest([5 1 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND 7 manna and mana AND use (green)
Pest([5 4 3 1 3 additionals+[0 -1 -2 -3] users],hands)%untap AND cast bounce AND fix AND 7 manna and mana AND use (black)
Pest([5 4 3 1 3 additionals+[0 -1 -2]],hands)%untap AND cast bounce AND fix AND 7 manna and mana AND use (red)
Pest([5 4 3 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND fix AND 7 manna and mana AND use (white)
Pest([5 4 3 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND fix AND 7 manna and mana AND use (blue)
Pest([5 4 3 1 3 additionals+[0 -1 -2] users],hands)%untap AND cast bounce AND fix AND 7 manna and mana AND use (green)


disp("etb-exit&enter the battlefield (Kami)")
freeSacs=3;
hitWhenDead=2;
hitWhenEnterExit=2+hitWhenDead;
freeTokens=2;% one of the free tokens is random and may only boost it little 
Pest([hitWhenEnterExit 2 freeTokens 1],hands)%dragon AND free casts AND free token AND free sac with return  
Pest([hitWhenEnterExit 1 freeSacs 1],hands)%dragon AND fools Demise AND sacs  AND omniscience 
Pest([hitWhenEnterExit freeTokens+1 1 freeSacs 2],hands)%dragon AND token AND coward AND sacs/greives  AND dracoGen/omniscience
Pest([1 5 5 5 5],hands)%call of the spirit dragon and DRAGONS (and cmdr for each color) (apoximately based on multi colors
Pest([1 1 freeSacs+1 1],hands)%atSushi AND death render AND sac/token AND sigel = cast the deck 

Pest([1 1],hands)%oblivioin AND astral
Pest([1 4 2],hands)%lithoEngine AND untap atrifact"s" AND artifact 5 mana
%inf mana
Pmana=Pest([1 1 2],hands)+Pest([1 1 2],hands)+Pest([2 2 2],hands);
Pest([hitWhenDead freeSacs+2 1 1],hands)*Pmana%dragon AND sacs/reflections AND puppet 



disp("land shinanigans with turn into (dragons)")
extraLands=4;
snowLands=5;
Pest([1 2 extraLands extraLands-1],hands)%sac 3 AND allow return AND play 2 and 3
Pest([2 2 snowLands],hands)%sac for no attack AND allow return

disp("rage (with that wich was taken)")
Pest([2 4 8],hands)%cmdr AND damage loop AND invincible AND seed damage 2 5 5 is ideal


disp("korvald king of prossh")
warning("need 'haunted crossroads'")
%note the search in use works with cmdr/mortuary so i think it can be double counted
Pest([2 3 2],hands)%(cmdr AND) prossh/search AND mortuary/threshold/crossroads AND earthcraft / alter
Pest([2 3 1 1],hands)%(cmdr AND) prossh/search AND mortuary/threshold/crossroads AND rite AND haste
Pest([2 1 3],hands)%(cmdr AND) prossh/search AND mortuary/threshold/crossroads AND succession/unrepentant/search
Pest([3 1 2 2],hands)%(cmdr AND) prossh/search/immerstrum AND aluren AND dragon egg/search AND mortuary/threshold/crossroads AND earthcraft / alter
Pest([3 1 2 1 1],hands)%(cmdr AND) prossh/search/immerstrum AND aluren AND dragon egg/search AND mortuary/threshold/crossroads AND rite AND haste
%a few more complicated loops added

disp("niv-mizzet")
Pest([2],hands)%(cmdr AND) curiosity/eye

disp("red treasures")
treasureMakers=8;
Pest([1 4  treasureMakers treasureMakers-1],hands)
Pest([1  treasureMakers-1],hands)%ring of three wishes for {heart turn AND copy heart AND artifact generation} AND more artifact gen (need to sac as responce to legendary selection)
Pest([1 1 1],hands)%mindlaver AND trading post
Pest([1 1 1],hands)%mana echos AND converter AND dragon roost 
Pest([1 1 1 2],hands)%splinter twin AND recless barbarian AND thornbite staff AND sink


disp("one Eye")
infMana=0;
infMana=infMana+Pest([2 2 3],hands);%monolith AND rings AND conversion
infMana=infMana+Pest([1 1 4],hands);%resonator copy AND untap AND mana
infMana=infMana+Pest([1 1 4],hands);%isochron copy AND untap AND mana
infMana=infMana+Pest([1 4 2],hands);%litho form copy AND untap AND mana
infMana
infMana*Pest([2 1],hands)%(One eye AND) AND semi-hast AND return to hand
infMana*Pest([1 2],hands)%trainer AND return to hand
infMana*Pest([1 1 2],hands)%Rohgahh AND Nogi AND return to hand
infMana*Pest([2],hands)%whisperer AND Roku
infMana*Pest([2 2],hands)%enchanted AND dragon makers (using other enchantments, but same idea)

disp("left overs (the falsely blamed)")
Pest([2 1],hands)% hive mind AND keen/helm
Pest([3 1 1],hands)% animate AND woldgorger (AND CMDR sink) AND trample & haste
Pest([1 1],hands)% oblivian AND astral


disp("userper 'king'")
Pest([1 1],hands)% (the king AND) bounce AND infMana
Pest([1],hands)%gates
critterSearch=2;%Likely need 3 x since they are used in one combo
Pest([1+critterSearch 1+critterSearch 1+critterSearch],hands)%champions

disp("Morpho")
infMana=0;
infMana=infMana+Pest([1 1],hands);%mirror AND early
infMana=infMana+Pest([2 1 3],hands);%critter land AND elf mana AND untap critter
infMana
infMana*Pest([5],hands)%mana sinks
Pest([2 2 2],hands)%Magosi/search AND nesting AND more counters
Pest([1 1],hands)%tunnel vision AND well placed twilights call