"""Trims the filmed frames to a common box and packs them as WebP sheets, 6 frames a row: pack.py OUT"""
import json,glob,os,sys
from concurrent.futures import ProcessPoolExecutor
from PIL import Image
O=sys.argv[1]; os.makedirs(O,exist_ok=True)
def one(f):
    j=json.load(open(f)); im=Image.open(f[:-4]+'png').convert('RGBA'); c=j['cell']
    fr=[im.crop((i%6*c,i//6*c,i%6*c+c,i//6*c+c)) for i in range(j['n'])]
    b=[x.getchannel('A').getbbox() for x in fr]; x0,y0,x1,y1=min(q[0] for q in b),min(q[1] for q in b),max(q[2] for q in b),max(q[3] for q in b)
    w,h=x1-x0,y1-y0; out=Image.new('RGBA',(w*6,h*-(-j['n']//6)))
    for i,x in enumerate(fr): out.paste(x.crop((x0,y0,x1,y1)),(i%6*w,i//6*h))
    n=os.path.basename(f)[:-5]; out.save(f'{O}/{n}.webp',quality=72,alpha_quality=80,method=4)
    edge=x0<=1 or y0<=1 or x1>=c-1
    return n,dict(n=j['n'],ms=j['ms'],loop=j['loop'],w=w,h=h,x=x0-c//2,y=j['floor']-y0),os.path.getsize(f'{O}/{n}.webp')//1024,edge
if __name__=='__main__':
    with ProcessPoolExecutor(5) as p: r=list(p.map(one,sorted(glob.glob('raw/*.json'))))
    json.dump({n:d for n,d,_,_ in r},open(f'{O}/actors.json','w'),separators=(',',':'))
    print(sum(k for _,_,k,_ in r),'KB',[(n,k,'EDGE' if e else '') for n,_,k,e in r])
