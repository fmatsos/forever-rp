"""finish.py OUT name...: sky, distance blur, warmth -> OUT/<name>.webp|avif (1920 wide)"""
import json,sys,os
import numpy as np
from PIL import Image,ImageFilter,ImageEnhance
A=json.load(open('plates.json')); O=sys.argv[1]
def sky(o,size):
    w,h=size; t=np.linspace(0,1,h)[:,None,None]; a,b,c=[np.array(x,float) for x in o.get('sky',[[0,0,0]]*3)]
    g=np.where(t<.5,a+(b-a)*t*2,b+(c-b)*(t-.5)*2)*np.ones((h,w,3)); g=np.broadcast_to(g,(h,w,3)).copy()
    if 'glow' in o:
        x,y,r,col=o['glow']; Y,X=np.mgrid[0:h,0:w]; d=np.hypot(X-x*w,(Y-y*h)*1.2)/(r*w); g+=np.clip(1-d,0,1)[...,None]**2*np.array(col)
    if o.get('stars'):
        q=np.random.default_rng(7); 
        for _ in range(o['stars']): x,y=q.integers(0,w),q.integers(0,int(h*.55)); g[y:y+2,x:x+2]+=q.integers(60,190)
    return Image.fromarray(np.clip(g,0,255).astype('u1'))
for n in sys.argv[2:]:
    o=A[n]; far=Image.open(f'p/{n}-far.png'); near=Image.open(f'p/{n}-near.png'); im=sky(o,far.size).convert('RGBA'); im.alpha_composite(far)
    im=im.convert('RGB').filter(ImageFilter.GaussianBlur(o.get('blur',3.2))).convert('RGBA')
    nb=near.copy(); m=near.getchannel('A').filter(ImageFilter.GaussianBlur(1.2)); nb=near.convert('RGB').filter(ImageFilter.GaussianBlur(o.get('soft',1.4))); im.paste(nb,(0,0),m)
    im=im.convert('RGB').resize((1920,round(1920*far.height/far.width)),Image.LANCZOS); im=ImageEnhance.Color(im).enhance(o.get('sat',1.1)); im=ImageEnhance.Contrast(im).enhance(o.get('con',1.08))
    os.makedirs(O,exist_ok=True); im.save(f'{O}/{n}.webp',quality=74,method=6); im.save(f'{O}/{n}.avif',quality=52); print(n,im.size,os.path.getsize(f'{O}/{n}.avif')//1024,'KB avif')
