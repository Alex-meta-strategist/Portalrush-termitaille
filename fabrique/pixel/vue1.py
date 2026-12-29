"""Où tombe un objet tenu à l'écran (première personne). Unité : u = position vue à 0,72 bloc ; bord droit 16:9 = 0,896, bas = -0,504."""
import numpy as np
from mesure import modele,np as _n
def coins(j):
    P=[]
    for e in j['elements']:
        r=e.get('rotation'); a,b=np.array(e['from'],float),np.array(e['to'],float)
        q=np.array([[x,y,z] for x in(a[0],b[0]) for y in(a[1],b[1]) for z in(a[2],b[2])])
        if r:
            o=np.array(r['origin'],float); rot=[0,0,0]
            if 'axis' in r: rot['xyz'.index(r['axis'])]=r['angle']
            else: rot=[r.get(k,0) for k in 'xyz']
            q=(q-o)@modele.tourner(rot)[:3,:3].T+o
        P.append(q)
    return np.vstack(P)
def R(rx,ry,rz):
    x,y,z=np.radians([rx,ry,rz]); c,s=np.cos,np.sin
    return np.array([[1,0,0],[0,c(x),-s(x)],[0,s(x),c(x)]])@np.array([[c(y),0,s(y)],[0,1,0],[-s(y),0,c(y)]])@np.array([[c(z),-s(z),0],[s(z),c(z),0],[0,0,1]])
def cadre(P,d):
    q=((P/16-.5)*np.array(d['scale']))@R(*d['rotation']).T+np.array(d['translation'])/16+[.56,-.52,-.72]
    v=q[:,:2]/-q[:,2:]*.72; return v.min(0),v.max(0)
