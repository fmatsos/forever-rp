"""cams.py scene 'x,y>x,y[,up]' ...: cameras at a walker's height above the ground"""
import json,sys,numpy as np
s=sys.argv[1]; d=json.load(open(f'b/{s}.json')); raw=open(f'b/{s}.bin','rb').read()
L=np.vstack([np.frombuffer(raw,'<f4',x['nv']*12,x['v']).reshape(-1,12)[:,:3] for x in d if x['kind']=='land'])
def g(x,y):
    q=np.hypot(L[:,0]-x,L[:,1]-y); i=np.argsort(q)[:4]; w=1/(q[i]+.01); return float((L[i,2]*w).sum()/w.sum())
v=[]
for a in sys.argv[2:]:
    p,t=a.split('>'); x,y=map(float,p.split(',')[:2]); T=list(map(float,t.split(','))); z=g(x,y)+2.4
    v.append(dict(name=a,eye=[x,y,z],to=[T[0],T[1],(T[2] if len(T)>2 else g(T[0],T[1])+2.2)],fov=50))
    print(a,round(z,1),v[-1]['to'][2])
json.dump(v,open('v.json','w'))
