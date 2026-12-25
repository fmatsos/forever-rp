import struct
from PIL import Image
def load(p):
    d=open(p,'rb').read()
    if d[:4]==b'BLP2' and d[8]==3:
        w,h=struct.unpack('<II',d[12:20]); o=struct.unpack('<I',d[20:24])[0]
        return Image.frombuffer('RGBA',(w,h),d[o:o+w*h*4],'raw','BGRA',0,1)
    return Image.open(p).convert('RGBA')
