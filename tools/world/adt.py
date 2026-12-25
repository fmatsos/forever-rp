import struct
from collections import defaultdict
def chunks(d,o=0,end=None,rev=True):
    end=end or len(d)
    while o+8<=end:
        m=d[o:o+4]; n=struct.unpack_from('<I',d,o+4)[0]; yield (m[::-1] if rev else m).decode('latin1'),o+8,n; o+=8+n
def objs(f):
    d=open(f,'rb').read(); m2=[]; wmo=[]
    for c,o,n in chunks(d):
        if c=='MDDF':
            for i in range(n//36): q=struct.unpack_from('<II6fHH',d,o+i*36); m2.append(dict(id=q[0],pos=q[2:5],rot=q[5:8],s=q[8]/1024,fl=q[9]))
        if c=='MODF':
            for i in range(n//64): q=struct.unpack_from('<II12fHHHH',d,o+i*64); wmo.append(dict(id=q[0],pos=q[2:5],rot=q[5:8],fl=q[14],set=q[15],s=q[17]/1024 if q[14]&4 else 1))
    return m2,wmo
W=lambda p:(17066.6667-p[2],17066.6667-p[0],p[1])
