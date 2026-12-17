from tkinter import *
from tkinter import ttk
from tkinter import filedialog as fd

from GetImage import getImageLocByMultiverseId
from PIL import ImageTk, Image

from CardSet import *
from MtgDbHelper import *

class DeckViewer:
    def __init__(self) -> None:

        self.mainWindow= Tk()
        self.mainWindow.geometry("700x500")
        self.mainWindow.wm_aspect(7, 5, 7, 5)

        #load deck
        self.adddeck = Button(self.mainWindow, text="Load Deck", command=self.setupdeck)
        self.adddeck.place(relx=0.16, rely=0.05,relwidth=0.09, relheight=0.05)
        #select decks
        self.decks = Listbox(self.mainWindow)#,justify="right",)
        self.decks.place(relx=.05, rely=0.15,relwidth=0.2, relheight=0.2)
        self.decks.DeckViewer=self
        self.decks.bind("<<ListboxSelect>>", self.updateCards)
        #select card
        self.cards = Listbox(self.mainWindow)
        self.cards.place(relx=0.05, rely=0.4,relwidth=0.2, relheight=0.55)
        self.cards.bind("<<ListboxSelect>>", self.updateCard)
        #a card
        self.card = Canvas(self.mainWindow) 
        self.card.place(relx=0.3, rely=0.05, relwidth=0.45, relheight=0.9)
        self.imTk=None
        self.cardIm=self.card.create_image(0,0, anchor=NW)
        self.card1ind=-1

        #self.CP=None
        #self.cardDist=None
        self.mainWindow.self=self

        if(MtgDbHelper.cards is None):
            self.DBHelper=MtgDbHelper()
            self.DBHelper.initDb(False)
            #todo add some checks incase DB is not set up
        self.CS=CardSet(MtgDbHelper.cards.internalSet)

        self.mainWindow.mainloop()

    def updateCards(event,other):

        self = event.mainWindow.self

        dn=self.decks.curselection()
        if len(dn) == 0:
            return
        self.decks.selection_get()
        if(dn==0):
            decks=self.CP.deckNames
        else:
            decks=[self.decks.selection_get()]
        self.cards.delete(0,END)
        for dn in decks:
            if not (".cod" in dn):
                with open(dn, "r") as f:
                    name=f.readline().replace('\n',"")
                    while name:
                        self.cards.insert(END,name)
                        name=f.readline().replace('\n',"")
                f.close()
            else:
                print("TODO: read cocatrice deck")

    def updateCard(event,other):

        self = event.mainWindow.self

        cs=self.cards.curselection()
        if len(cs) == 0:
            return
        
        cn=self.cards.selection_get()
        cardInd=self.CS.findCards([cn])
        self.card1ind=cardInd[0]
        card=self.CS.internalSet[cardInd[0]]
        imLoc=getImageLocByMultiverseId(card.multiverseid)
        x=self.card.winfo_width()
        y=self.card.winfo_height()
        print(imLoc)
        im=Image.open(imLoc)
        im2=im.resize((x,y))
        self.imTk=ImageTk.PhotoImage(im2)
        self.card.itemconfig(self.cardIm, image=self.imTk)

    def setupdeck(self): 
        #file dialog and add to decks
        names=fd.askopenfilenames(initialdir="/media/VMShare/")
        for dn in names:
            self.decks.insert(END,dn)

if __name__ == '__main__':

    CPV=DeckViewer()