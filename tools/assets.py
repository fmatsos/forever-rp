"""Cuts the game's textures into the site's images: assets.py OUT"""
import sys,os
from PIL import Image
from blpread import load
O=sys.argv[1]; os.makedirs(O,exist_ok=True)
W=lambda im,n,q=82: im.save(f'{O}/{n}.webp',quality=q,method=6)
c=lambda n: Image.open(f'cut/{n}.png').convert('RGBA')
def half(im,k=2): return im.resize((max(1,im.width//k),max(1,im.height//k)),Image.LANCZOS)
# lands
for n,i in dict(road=7963777,hall=7963781,world=7963776,barrow=7963774,isle=7950679,jungle=7963734,dalaran=7963775,coast=8423398).items():
    im=load(f'blp/{i}.blp'); im=im.crop(im.getchannel('A').point(lambda v:255*(v>250)).getbbox()).convert('RGB'); print(n,im.size)
    for w in (1920,960):
        r=im if w==1920 else im.crop(((im.width-im.height)//2,0,(im.width+im.height)//2,im.height)) # a phone shows the middle
        r=r.resize((w,round(r.height*w/r.width)),Image.LANCZOS)
        r.save(f'{O}/{n}-{w}.webp',quality=72,method=6); r.save(f'{O}/{n}-{w}.avif',quality=50)
    if n=='road': og=im
# frames as nine slices
def nine(name,tl,t,tr,l,r,bl,b,br,mid=None,k=1):
    w,h=t.width,l.height
    im=Image.new('RGBA',(tl.width+w+tr.width,tl.height+h+bl.height)); x,y=tl.width,tl.height
    for p,q in ((tl,(0,0)),(t,(x,0)),(tr,(x+w,0)),(l,(0,y)),(r,(x+w,y)),(bl,(0,y+h)),(b,(x,y+h)),(br,(x+w,y+h))): im.paste(p,q)
    if k>1: im=half(im,k)
    print(name,im.size,tl.size,bl.size,'/',k); im.save(f'{O}/{name}.png'); W(im,name,90)
m='ui-frame-metal-'
nine('window',c(m+'cornertopleft-2x'),c(m+'edgetop-2x'),c(m+'cornertopright-2x'),c(m+'edgeleft-2x'),c(m+'edgeright-2x'),c(m+'cornerbottomleft-2x'),c(m+'edgebottom-2x'),c(m+'cornerbottomright-2x'))
im=c('ui-diamonddialogbox-border-2x'); W(im,'dialog',90); print('dialog',im.size)
b='128-redbutton-'
for s in ('','-pressed'):
    a,m_,z=c(b+'left'+s),c(b+'center'+s),c(b+'right'+s); im=Image.new('RGBA',(a.width+64+z.width,128)); im.paste(a,(0,0)); im.paste(m_,(a.width,0)); im.paste(z,(a.width+64,0)); W(im,'button'+s,88)
for n,f in dict(gryphon='ui-hud-actionbar-gryphon-left-2x',slot='ui-hud-actionbar-iconframe-2x',barframe='ui-hud-actionbar-frame-2x',minimap='ui-hud-minimap-frame-2x',zonebar='ui-hud-minimap-header-button-2x',sun='ui-hud-minimap-daycycle-2x',moon='ui-hud-minimap-nightcycle-2x',cycle='ui-hud-minimap-frame-cycle-2x',unit='ui-hud-unitframe-player-portraiton-2x',health='ui-hud-unitframe-player-portraiton-bar-health-2x',mana='ui-hud-unitframe-player-portraiton-bar-mana-2x',track='ui-questtracker-primary-objective-header-2x',check='ui-questtracker-tracker-check-2x',nub='ui-questtracker-objective-nub-2x',inset='common-insideframe-2x',ornate='spellbook-item-iconframe',card='collections-titles-card-2x').items():
    im=c(f); print(n,im.size); W(im,n,88)
for n in ('background','frame','fill-experience','fill-rested'):
    im=c(f'ui-hud-experiencebar-{n}-2x'); W(im,'xp-'+n.split('-')[-1],88)
# paper, stone
def crop(i,n,box,size=None,q=80,rgb=False):
    im=load(f'blp/{i}.blp').crop(box); im=im.resize(size,Image.LANCZOS) if size else im; W(im.convert('RGB') if rgb else im,n,q); print(n,im.size)
for n,i in (('page-left',8116706),('page-right',8116704)):
    im=load(f'blp/{i}.blp'); x0,_,x1,y1=im.getchannel('A').point(lambda v:255*(v>250)).getbbox(); crop(i,n,(x0,140,x1,y1),(800,round(800*(y1-140)/(x1-x0))),84) # without the title bar
crop(3813080,'quest',(0,14,297,403)); crop(130650,'toast',(0,0,300,88)); crop(130661,'parchment',(0,0,512,256),None,80,True); crop(374155,'rock',(0,0,512,512),(256,256),70,True)
for n,i in dict(present=135912,greet=135879,friend=135917,toast=132789,battle=132333,victory=132788,thanks=135909,farewell=136222,npc=135889,rest=132341,look=237297,tend=132363,think=135934,campfire=7808148,road=7808147).items(): W(load(f'blp/{i}.blp'),'icon-'+n,85)
