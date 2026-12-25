"""cut.py: every named piece of an atlas -> cut/<name>.png"""
import csv,sys,os
from blpread import load
os.makedirs('cut',exist_ok=True)
at={r['ID']:r['FileDataID'] for r in csv.DictReader(open('UiTextureAtlas.csv'))}
for m in csv.DictReader(open('UiTextureAtlasMember.csv')):
    f=at.get(m['UiTextureAtlasID'])
    if f and os.path.exists(f'blp/{f}.blp') and 'c60' in m['CommittedName']:
        c=globals().setdefault('C',{}); 
        if f not in c: c[f]=load(f'blp/{f}.blp')
        b=[int(m['Committed'+k]) for k in ('Left','Top','Right','Bottom')]
        c[f].crop(b).save('cut/'+m['CommittedName'].strip('_!').lower().replace('-c60','')+'.png')
