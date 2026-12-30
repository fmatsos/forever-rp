"""compose.py OUT: sky, far, near, shadows, people -> place-*.avif|webp (2560 wide); the poses of the tavern as cut-outs with where they stand"""
import json,sys,os,numpy as np
from PIL import Image,ImageFilter,ImageEnhance
sys.path.insert(0,'.')
import importlib.util
src=open('finish.py').read(); src=src[:src.index('for n in sys.argv')].replace("O=sys.argv[1]","O=''"); ns={}; exec(src,ns); sky=ns['sky']
O=sys.argv[1]; F=json.load(open('scenes-final.json')); P=json.load(open('plates.json')); PT=json.load(open('p/points.json')); PT['camp']['fire']=[64,58.6] # the logs, not the middle of the stones
K=float(os.environ.get('K',1)); SZ=(round(2560*K),round(1280*K)); # K=1.5: the pictures of the large screens, place-*-big, and the poses

def calm(im): # the client's compressed ground has stray coloured dots: the colours are smoothed, not the drawing
    y,b,r=im.convert('RGB').convert('YCbCr').split(); q=ImageFilter.GaussianBlur(4); c=Image.merge('YCbCr',(y,b.filter(ImageFilter.MedianFilter(5)).filter(q),r.filter(ImageFilter.MedianFilter(5)).filter(q))).convert('RGB'); return c
def L(n,size=None):
    im=Image.open(f'p/{n}.png').convert('RGBA').resize(size or SZ,Image.LANCZOS)
    if n.endswith('-near') and n.split('-')[0] in ('road','camp','town','quest'): im=Image.merge('RGBA',(*calm(im).split(),im.getchannel('A')))
    return im
FIRE=Image.open('fire.webp').convert('RGBA'); fw,fh=FIRE.width//4,FIRE.height//4
def grade(im): return ImageEnhance.Contrast(ImageEnhance.Color(im).enhance(1.12)).enhance(1.07)
def shade(n):
    a=np.asarray(L(n+'-shadow').getchannel('A').filter(ImageFilter.GaussianBlur(5*K)),float)*.5; c=np.asarray(L(n+'-contact').getchannel('A').filter(ImageFilter.GaussianBlur(9*K)),float)*.62
    m=Image.new('RGBA',SZ,(8,5,12,0)); m.putalpha(Image.fromarray((255-(255-a)*(255-c)/255).astype('u1'))); return m
def glow(im,x,y,r,col):
    a=np.asarray(im,float); Y,X=np.mgrid[0:SZ[1],0:SZ[0]]; d=np.clip(1-np.hypot(X-x,Y-y)/r,0,1)[...,None]**2; return Image.fromarray(np.clip(255-(255-a)*(255-d*np.array(col))/255,0,255).astype('u1'))
def flame(im,x,y,h,k=5):
    f=FIRE.crop((k%4*fw,k//4*fh,k%4*fw+fw,k//4*fh+fh)); w=int(h*fw/fh); f=f.resize((w,h),Image.LANCZOS); a=np.asarray(im,float).copy(); q=np.asarray(f,float); x0,y0=int(x-w/2),int(y-h*.86); s=a[y0:y0+h,x0:x0+w]; e=q[...,:3]*q[...,3:]/255*1.25; a[y0:y0+h,x0:x0+w]=255-(255-s)*(255-np.clip(e,0,255))/255; return Image.fromarray(np.clip(a,0,255).astype('u1'))
def out(im,n,q=54):
    im.save(f'{O}/place-{n}.avif',quality=q,speed=4); im.resize((1920,960),Image.LANCZOS).save(f'{O}/place-{n}.webp',quality=76,method=6); print(n,os.path.getsize(f'{O}/place-{n}.avif')//1024,os.path.getsize(f'{O}/place-{n}.webp')//1024,'KB')
EMPTY=os.environ.get('EMPTY') # the places without anybody nor fire, lossless: for patch.py
for n,s in F['scenes'].items():
    o={**P[s['plate']],**s}; im=sky(o,SZ).convert('RGBA'); im.alpha_composite(L(n+'-far')); im=im.convert('RGB').filter(ImageFilter.GaussianBlur((1.6 if n!='table' else 3)*K)).convert('RGBA'); im.alpha_composite(L(n+'-near'))
    if s.get('who') and not EMPTY: im.alpha_composite(shade(n)); im.alpha_composite(L(n+'-actors'))
    im=im.convert('RGB'); pt=PT.get(n,{}).get('fire')
    if pt:
        x,y=pt[0]/100*SZ[0],pt[1]/100*SZ[1]
        if n=='camp':
            im=glow(im,x,y-60*K,560*K,(150,72,20))
            for dx,h,k in () if EMPTY else ((-34,190,2),(30,170,9),(0,250,5)): im=flame(im,x+dx*K,y,int(h*K),k)
        elif n=='tavern': im=glow(im,x,y,420*K,(110,55,14))
    if EMPTY: grade(im).save(f'{O}/empty-{n}.png'); continue
    if K>1: grade(im).save(f'{O}/place-{n}-big.avif',quality=50,speed=4); print(n,'big',os.path.getsize(f'{O}/place-{n}-big.avif')//1024,'KB'); continue
    out(grade(im),n)
    # the same place for a phone held upright: the same camera, a taller window on it
    if not os.path.exists(f'p/{n}-tall-near.png'): continue
    TS=(1116,1800); cy=json.load(open('portrait.json'))[n]; LL=lambda k:L(f'{n}-tall-{k}',TS)
    base=np.asarray(sky(o,(1024,512))); X,Y=np.meshgrid(np.linspace(-1,1,TS[0]),np.linspace(1,-1,TS[1])); u=((X*.5425+.12)+1)/2*1023; v=(1-(Y*1.75+cy))/2*511
    im=Image.fromarray(base[np.clip(np.abs(v),0,511).astype(int),np.clip(u,0,1023).astype(int)]).convert('RGBA'); im.alpha_composite(LL('far')); im=im.convert('RGB').filter(ImageFilter.GaussianBlur(1 if n!='table' else 2)).convert('RGBA'); im.alpha_composite(LL('near'))
    if s.get('who'):
        a,c=[np.asarray(LL(k).getchannel('A').filter(ImageFilter.GaussianBlur(r)),float)*q for k,r,q in (('shadow',4,.5),('contact',7,.62))]; m=Image.new('RGBA',TS,(8,5,12,0)); m.putalpha(Image.fromarray((255-(255-a)*(255-c)/255).astype('u1'))); im.alpha_composite(m); im.alpha_composite(LL('actors'))
    im=im.convert('RGB')
    if pt:
        k=1800/1.75/1280; x=((pt[0]/50-1-.12)/.5425+1)/2*TS[0]; y=(1-((1-pt[1]/50)-cy)/1.75)/2*TS[1]; SZ=TS
        if n=='camp':
            im=glow(im,x,y-48,int(560*k),(150,72,20))
            for dx,h,q in ((-34,190,2),(30,170,9),(0,250,5)): im=flame(im,x+dx*k,y,int(h*k),q)
        elif n=='tavern': im=glow(im,x,y,int(420*k),(110,55,14))
        K=float(os.environ.get('K',1)); SZ=(round(2560*K),round(1280*K))
    im=grade(im); im.save(f'{O}/tall-{n}.avif',quality=52,speed=4); im.resize((930,1500),Image.LANCZOS).save(f'{O}/tall-{n}.webp',quality=74,method=6); print(n,'tall',os.path.getsize(f'{O}/tall-{n}.avif')//1024,'KB')
if EMPTY: sys.exit()
R={}
for n in F['poses']:
    a=L(f'pose-{n}-actors'); a=Image.merge('RGBA',(*grade(a.convert('RGB')).split(),a.getchannel('A'))); im=shade('pose-'+n); im.alpha_composite(a); al=im.getchannel('A').point(lambda v:255*(v>6)); x0,y0,x1,y1=al.getbbox(); im=im.crop((x0,y0,x1,y1)); im.save(f'{O}/pose-{n}.webp',quality=82,alpha_quality=85,method=6)
    h=a.getchannel('A').point(lambda v:255*(v>128)).getbbox(); R[n]=dict(x=round(x0/25.6/K,2),y=round(y0/12.8/K,2),w=round((x1-x0)/25.6/K,2),h=round((y1-y0)/12.8/K,2),top=round(h[1]/12.8/K,2),mid=round((h[0]+h[2])/51.2/K,2),px=x1-x0,py=y1-y0); print(n,os.path.getsize(f'{O}/pose-{n}.webp')//1024,R[n])
json.dump(R,open(f'{O}/poses.json','w'),separators=(',',':'))
