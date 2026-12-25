"""bundle.py scene: what stands around a spot of the world (terrain, buildings, trees...) -> b/<scene>.bin + .json, textures in t/

The files of the client are fetched as they are needed (get.sh). World axes: x north, y west, z up.
"""
import json, math, os, struct, subprocess, sys
import numpy as np
sys.path.insert(0, '..')
from adt import chunks, objs, W
from blpread import load
from PIL import Image

SC = json.load(open('scenes.json'))
MAPS = {'azeroth': 775971}
def need(ids):
    ids = [str(i) for i in dict.fromkeys(ids) if i and not os.path.exists(f'f/{i}')]
    if ids: subprocess.run(['bash', 'get.sh', *ids], check=True)
def rd(i):
    need([i]); return open(f'f/{i}', 'rb').read()
def rot(axis, deg):
    a = math.radians(deg); c, s = math.cos(a), math.sin(a)
    return np.array({'x': [[1,0,0],[0,c,-s],[0,s,c]], 'y': [[c,0,s],[0,1,0],[-s,0,c]], 'z': [[c,-s,0],[s,c,0],[0,0,1]]}[axis])
B = np.array([[0,0,-1],[-1,0,0],[0,1,0]], float)
def place(o):
    R = rot('z', 180) @ B @ rot('y', o['rot'][1]-270) @ rot('z', -o['rot'][0]) @ rot('x', o['rot'][2]-90) * o['s']
    return R, np.array(W(o['pos']))
def quat(q):
    x,y,z,w = q
    return np.array([[1-2*(y*y+z*z),2*(x*y-z*w),2*(x*z+y*w)],[2*(x*y+z*w),1-2*(x*x+z*z),2*(y*z-x*w)],[2*(x*z-y*w),2*(y*z+x*w),1-2*(x*x+y*y)]])

draws, blob, texs = [], [], set()
def add(v, idx, tex, kind, cut=0, two=0, col=None, extra=None):
    """v: n x 8 (position, normal, uv); col: n x 4 baked light."""
    col = np.ones((len(v),4),'f4') if col is None else col
    data = np.hstack([v.astype('f4'), col.astype('f4')]).tobytes(); idx = np.asarray(idx,'u4')
    d = dict(kind=kind, tex=tex, cut=cut, two=two, v=sum(map(len,blob)), nv=len(v)); blob.append(data)
    d['i'] = sum(map(len,blob)); d['ni'] = len(idx); blob.append(idx.tobytes()); d.update(extra or {}); draws.append(d)
    for t in (tex if isinstance(tex,list) else [tex]): texs.add(t)

models = {}
def m2(i):
    if i in models: return models[i]
    raw = rd(i); sk, tx, d = [], [], raw
    for c,o,n in chunks(raw, rev=False):
        if c == 'MD21': d = raw[o:o+n]
        if c == 'SFID': sk = struct.unpack_from(f'<{n//4}I', raw, o)
        if c == 'TXID': tx = struct.unpack_from(f'<{n//4}I', raw, o)
        if c == 'MD20': break
    A = lambda o: struct.unpack_from('<II', d, o)
    out = []
    if sk:
        n,o = A(60); a = np.frombuffer(d,'u1',n*48,o).reshape(n,48); f = a[:, :].copy().view('<f4').reshape(n,12)
        v = np.hstack([f[:,0:3], f[:,5:8], f[:,8:10]])
        nt,ot = A(80); tt = [struct.unpack_from('<I',d,ot+k*16)[0] for k in range(nt)]
        nc,oc = A(128); tc = struct.unpack_from(f'<{nc}H',d,oc); nm,om = A(112); mt = [struct.unpack_from('<HH',d,om+k*4) for k in range(nm)]
        s = rd(sk[0]); H = struct.unpack_from('<10I',s,4); lv = np.frombuffer(s,'<u2',H[0],H[1]); ix = np.frombuffer(s,'<u2',H[2],H[3])
        for k in range(H[8]):
            b = struct.unpack_from('<Bb11H',s,H[9]+k*24); sub = struct.unpack_from('<10H',s,H[7]+b[3]*48)
            if b[7]: continue
            ti = tc[b[9]] if b[9] < nc else 0; t = tx[ti] if ti < len(tx) else 0
            fl,bl = mt[b[6]]
            if not t or bl > 2: continue # glows
            st = sub[4]+sub[1]*65536
            out.append((lv[ix[st:st+sub[5]]], t, .5 if bl else 0, fl & 4))
        models[i] = (v,out)
    else: models[i] = (None,[])
    return models[i]
inst = {}
def put(i, R, T):
    inst.setdefault(i, []).append((R,T))

def wmo(o, only=None):
    R,T = place(o); raw = rd(o['id']); g = dict((c,(p,n)) for c,p,n in chunks(raw))
    ng = struct.unpack_from('<I',raw,g['MOHD'][0]+4)[0]; mats = [struct.unpack_from('<16I',raw,g['MOMT'][0]+k*64) for k in range(g['MOMT'][1]//64)]
    gf = struct.unpack_from(f"<{g['GFID'][1]//4}I",raw,g['GFID'][0])[:ng]; need(gf)
    for f in gf:
        d = rd(f)
        for c,p,n in chunks(d):
            if c != 'MOGP': continue
            fl = struct.unpack_from('<I',d,p+8)[0]; s = {}
            for c2,p2,n2 in chunks(d,p+68,p+n): s.setdefault(c2,(p2,n2))
            if 'MOVT' not in s or 'MOBA' not in s: continue
            nv = s['MOVT'][1]//12; P = np.frombuffer(d,'<f4',nv*3,s['MOVT'][0]).reshape(-1,3); N = np.frombuffer(d,'<f4',nv*3,s['MONR'][0]).reshape(-1,3); U = np.frombuffer(d,'<f4',nv*2,s['MOTV'][0]).reshape(-1,2)
            I = np.frombuffer(d,'<u2' if 'MOVI' in s else '<u4',s['MOVI'][1]//2 if 'MOVI' in s else s['MOVX'][1]//4,(s.get('MOVI') or s['MOVX'])[0])
            inside = bool(fl & 0x2000); C = np.ones((nv,4),'f4')
            if 'MOCV' in s: C = np.frombuffer(d,'u1',nv*4,s['MOCV'][0]).reshape(-1,4)[:,[2,1,0,3]]/255.
            C = C.copy(); C[:,3] = 0 if inside else 1 # 0: lit by what the building bakes in
            V = np.hstack([P@R.T+T, N@R.T/o['s'], U])
            for k in range(s['MOBA'][1]//24):
                q = s['MOBA'][0]+k*24; big = struct.unpack_from('<H',d,q+10)[0]; st,cnt,lo,hi,bf,mi = struct.unpack_from('<IHHHBB',d,q+12)
                m = mats[big if bf&2 else mi]
                if not m[3] : continue
                add(V[lo:hi+1], I[st:st+cnt].astype('u4')-lo, m[3], 'wmo', .5 if m[2] else 0, m[0]&4, C[lo:hi+1])
    if 'MODD' in g:
        ids = struct.unpack_from(f"<{g['MODI'][1]//4}I",raw,g['MODI'][0]) if 'MODI' in g else []
        sets = [struct.unpack_from('<II',raw,g['MODS'][0]+k*32+20) for k in range(g['MODS'][1]//32)]
        for k in dict.fromkeys([0,o['set']]):
            if k >= len(sets): continue
            for j in range(sets[k][0],sets[k][0]+sets[k][1]):
                q = g['MODD'][0]+j*40; nm = struct.unpack_from('<I',raw,q)[0]&0xffffff; x = struct.unpack_from('<8f',raw,q+4)
                if nm < len(ids) and ids[nm]: put(ids[nm], R@quat(x[3:7])*x[7], R@np.array(x[:3])+T)

def terrain(tile, cx, cy, far):
    root, tex = rd(tile[0]), rd(tile[3]); mdid = []
    ch = [(o,n) for c,o,n in chunks(root) if c == 'MCNK']; tch = []
    for c,o,n in chunks(tex):
        if c == 'MDID': mdid = struct.unpack_from(f'<{n//4}I',tex,o)
        if c == 'MCNK': tch.append((o,n))
    for (o,n),(to,tn) in zip(ch,tch):
        px,py,pz = struct.unpack_from('<3f',root,o+0x68)
        if math.hypot(px-16-cx,py-16-cy) > far: continue
        s = dict((c,(p,m)) for c,p,m in chunks(root,o+128,o+n)); h = np.frombuffer(root,'<f4',145,s['MCVT'][0]); nr = np.frombuffer(root,'i1',435,s['MCNR'][0]).reshape(-1,3)/127.
        cv = np.frombuffer(root,'u1',580,s['MCCV'][0]).reshape(-1,4)[:,[2,1,0]]/127. if 'MCCV' in s else np.ones((145,3))
        P = np.zeros((145,3)); k = 0; step = 33.3333/8
        for r in range(17):
            for c in range(8 if r%2 else 9): P[k] = (px-r*step/2, py-(c+(.5 if r%2 else 0))*step, pz+h[k]); k += 1
        uv = np.stack([(py-P[:,1])/33.3333,(px-P[:,0])/33.3333],1); I = []
        fl = struct.unpack_from('<I',root,o)[0]; lo = struct.unpack_from('<H',root,o+0x3c)[0]; hi = struct.unpack_from('<Q',root,o+0x14)[0]
        for r in range(8):
            for c in range(8):
                if (hi>>(r*8+c))&1 if fl&0x10000 else (lo>>((r//2)*4+c//2))&1: continue
                a=r*17+c; m=a+9; b=a+17; I += [a,m,a+1, a+1,m,b+1, b+1,m,b, b,m,a]
        if not I: continue
        ts = dict((c,(p,m)) for c,p,m in chunks(tex,to,to+tn)); L = [struct.unpack_from('<4I',tex,ts['MCLY'][0]+j*16) for j in range(ts['MCLY'][1]//16)] if 'MCLY' in ts else []
        mix = np.zeros((64,64,4),'u1')
        for j,l in enumerate(L[1:4]):
            q = ts['MCAL'][0]+l[2]; end = ts['MCAL'][0]+ts['MCAL'][1]
            if l[1]&0x200:
                out=[]
                while len(out)<4096 and q<end:
                    w=tex[q]; q+=1; c=w&127
                    if w&128: out += [tex[q]]*c; q+=1
                    else: out += tex[q:q+c]; q+=c
                a=np.array(out[:4096]+[0]*(4096-len(out)),'u1')
            else: a=np.frombuffer(tex,'u1',4096,q) if (L[j+2][2]-l[2] if j+2<len(L) else ts['MCAL'][1]-l[2])>=4096 else np.repeat(np.frombuffer(tex,'u1',2048,q),2)
            mix[:,:,j]=a.reshape(64,64)
        mix[:,:,3]=255; name=f'mix-{round(px)}-{round(py)}'; Image.fromarray(mix,'RGBA').save(f't/{name}.png')
        V = np.hstack([P,nr,uv]); T=[mdid[l[0]] for l in L[:4]] or [mdid[0]]; T += [T[0]]*(4-len(T))
        add(V,I,T+[name],'land',0,0,np.hstack([cv,np.ones((145,1))]),dict(layers=len(L)))

def png(t):
    if isinstance(t,str) or os.path.exists(f't/{t}.png'): return
    try: im=load(f'f/{t}')
    except Exception as e: print('texture',t,e); im=Image.new('RGBA',(4,4),(120,110,90,255))
    im.thumbnail((512,512)); im.save(f't/{t}.png')

if __name__ == '__main__':
    name=sys.argv[1]; s=SC[name]; os.makedirs('t',exist_ok=True); os.makedirs('b',exist_ok=True); cx,cy=s['at'][:2]
    wdt=rd(MAPS[s.get('map','azeroth')]); maid=[o for c,o,n in chunks(wdt) if c=='MAID'][0]
    col,row=lambda y:int(32-y/533.3333),lambda x:int(32-x/533.3333); seen=set(); far=s.get('far',260); near=s.get('near',110)
    for ty in range(row(cx+far),row(cx-far)+1):
        for tx in range(col(cy+far),col(cy-far)+1):
            tile=struct.unpack_from('<8I',wdt,maid+(ty*64+tx)*32)
            if not tile[0]: continue
            need([tile[0],tile[1],tile[3]])
            if not s.get('inside'): terrain(tile,cx,cy,far)
            m,w=objs(f'f/{tile[1]}')
            for o in w:
                p=W(o['pos']); k=(o['id'],tuple(round(v) for v in p))
                if k in seen or math.hypot(p[0]-cx,p[1]-cy)>(s.get('inside') and 25 or near*1.6): continue
                seen.add(k); wmo(o)
            for o in m if not s.get('inside') else []:
                p=W(o['pos']); k=(o['id'],tuple(round(v,1) for v in p)); dist=math.hypot(p[0]-cx,p[1]-cy)
                if k in seen or dist>near*(1.8 if o['s']>.9 else 1): continue
                seen.add(k); put(o['id'],*place(o))
    print(name,len(inst),'models',sum(map(len,inst.values())),'placed',flush=True)
    need(inst)
    for i,l in inst.items():
        try: v,parts=m2(i)
        except Exception as e: print('model',i,repr(e)[:80]); continue
        for idx,t,cut,two in parts:
            u,ix=np.unique(idx,return_inverse=True); vs=[]; ii=[]
            for k,(R,T) in enumerate(l):
                q=v[u].copy(); q[:,:3]=q[:,:3]@R.T+T; nn=q[:,3:6]@R.T; q[:,3:6]=nn/np.maximum(np.linalg.norm(nn,axis=1,keepdims=True),1e-6); vs.append(q); ii.append(ix+k*len(u))
            add(np.vstack(vs),np.concatenate(ii),t,'m2',cut,two)
    need([t for t in texs if not isinstance(t,str)]); [png(t) for t in texs]
    open(f'b/{name}.bin','wb').write(b''.join(blob)); json.dump(draws,open(f'b/{name}.json','w')); print(name,len(draws),'draws',sum(map(len,blob))//1024,'KB',len(texs),'textures')
