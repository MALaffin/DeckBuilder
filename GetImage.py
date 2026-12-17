import matplotlib.pyplot as plt
import requests
import numpy as np
from matplotlib import image
from os.path import exists
from os import makedirs


def saveIm(multiverse_id: int, output_path: str, version: str = "large"):
    """
    Downloads an MTG card image as a JPG using its Multiverse ID.
    Use version='large', 'normal', or 'small' for JPG format.
    """
    url = f"https://api.scryfall.com/cards/multiverse/{multiverse_id}?format=image&version={version}"
    params = {
        "format": "image",
        "version": version  # 'large', 'normal', and 'small' are served as JPGs
    }
    headers = {
        "User-Agent": "MTGImageFetcher/1.0",
        "Accept": "image/jpeg,*/*"
    }

    response = requests.get(url, params=params, headers=headers)
    
    if response.status_code == 200:
        with open(output_path, "wb") as file:
            file.write(response.content)
        print(f"Successfully downloaded {output_path}")
    else:
        print(f"Failed to download (Status {response.status_code}): {response.text}")



def getImageLocByMultiverseId(multiverseid):
    #image_url = 'https://gatherer.wizards.com/Handlers/Image.ashx?multiverseid=' + multiverseid + '&type=card'
    imDir='/media/VMShare/Images/';
    if not exists(imDir):
        makedirs(imDir)
    imLoc = imDir + multiverseid + '.jpg'
    if not exists(imLoc):
        #req = requests.get(image_url,verify=False).content
        #with open(imLoc, 'wb') as handler:
        #    handler.write(req)
        saveIm(multiverseid,imLoc)
    return imLoc

def getImageByMultiverseId(multiverseid):
    imLoc = getImageLocByMultiverseId(multiverseid)
    img = image.imread(imLoc)
    return img


def imageCombo(multiIds):
    figId = str(multiIds)
    fig, ax = plt.subplots(nrows=1, ncols=len(multiIds), figsize=(5*len(multiIds), 7), num=figId)
    for ind in range(len(multiIds)):
        title = str(multiIds[ind])
        data = getImageByMultiverseId(multiIds[ind])
        if len(multiIds) == 1:
            h = ax.imshow(data, aspect='auto')
            ax.set_title(title)
        else:
            h = ax[ind].imshow(data, aspect='auto')
            ax[ind].set_title(title)
        plt.tight_layout()
    plt.show(block=True)
    print(multiIds)
