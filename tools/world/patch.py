"""patch.py EMPTY OUT: the ground behind those whom the pictures already show, for the page to draw them live over it; and what stands before the others"""
import json,sys
from PIL import Image
E,O=sys.argv[1:3]; C=json.load(open('clips.json'))
for n in ('road-borin','camp-borin','town-talk','quest-captain'):
    im=Image.open(f"{E}/empty-{C[n]['scene']}.png").convert('RGB'); x,y,w,h=C[n]['box']; W,H=im.size; im.crop((round(x*W/100),round(y*H/100),round((x+w)*W/100),round((y+h)*H/100))).save(f'{O}/{n}.webp',quality=86,method=6)
