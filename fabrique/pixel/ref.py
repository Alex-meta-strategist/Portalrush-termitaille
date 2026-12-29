import sys,json,glob,numpy as np
from pathlib import Path
from PIL import Image,ImageDraw
sys.path.insert(0,glob.glob('/root/.claude/skills/synced/*/portalrush-ile/scripts')[0])
import modele
T=Path('/tmp/w/tex/assets')
def java(ile,chem):
    j=json.load(open(T/ile/'models/item'/(chem+'.json')))
    m=modele.Modele(); cubes=[]
    for e in j['elements']:
        r=e.get('rotation'); rot=[0,0,0]; o=[8,8,8]
        if r:
            o=r['origin']
            if 'axis' in r: rot['xyz'.index(r['axis'])]=r['angle']
            else: rot=[r.get(k,0) for k in 'xyz']
        cubes.append(dict(**{'from':e['from'],'to':e['to']},origin=o,rotation=rot,faces={k:dict(uv=f.get('uv',[0,0,16,16]),texture=0) for k,f in e['faces'].items()}))
    m.bones={'r':dict(parent=None,origin=np.zeros(3),rot=np.zeros(3),cubes=cubes)};m.order=['r'];m.anims={}
    m.tex=Image.open(T/j['textures']['0'].replace(':','/textures/').join(['','.png'])).convert('RGBA') if 0 else Image.open(str(T/j['textures']['0'].split(':')[0]/'textures'/j['textures']['0'].split(':')[1])+'.png').convert('RGBA')
    m.textures=[m.tex]; m.uv=(16,16); return m
L=[(f.split('/')[-5],'armes/'+Path(f).stem) for f in sorted(glob.glob(str(T/'*/models/item/armes/*.json')))]+[('malenuit','objets/cle_videfer'),('malenuit','objets/sanguine')]
def profil(m,t):
    b=None
    for y in (0,30,60,90,120,150):
        im=modele.dessiner(m,yaw=y+8,pitch=8,taille=t); n=(np.array(im)[...,3]>0).sum()
        if b is None or n>b[0]: b=(n,im)
    return b[1]
if __name__=='__main__':
    for p in range(0,len(L),12):
        S=Image.new('RGB',(4*330,3*350),(120,130,140)); d=ImageDraw.Draw(S)
        for n,(i,c) in enumerate(L[p:p+12]):
            im=profil(java(i,c),320); im.save(f'/tmp/w/ref/{i}_{Path(c).stem}.png')
            S.paste(im,(n%4*330+5,n//4*350+20),im); d.text((n%4*330+5,n//4*350+4),f'{i} {c}',fill='white')
        S.save(f'/tmp/w/ref/_p{p//12}.png')
