import sys; sys.path.insert(0,'/tmp/w/s')
import numpy as np, json
from ref import L,T
import modele
def bornes(j):
    P=[]
    for e in j['elements']:
        r=e.get('rotation'); a,b=np.array(e['from'],float),np.array(e['to'],float)
        q=np.array([[x,y,z] for x in(a[0],b[0]) for y in(a[1],b[1]) for z in(a[2],b[2])])
        if r:
            o=np.array(r['origin'],float); rot=[0,0,0]
            if 'axis' in r: rot['xyz'.index(r['axis'])]=r['angle']
            else: rot=[r.get(k,0) for k in 'xyz']
            M=modele.tourner(rot)[:3,:3]; q=(q-o)@M.T+o
        P.append(q)
    P=np.vstack(P); return P.min(0),P.max(0)
if __name__=='__main__':
    for i,c in L:
        j=json.load(open(T/i/'models/item'/(c+'.json'))); a,b=bornes(j); d=j['display']
        print(f"{c:28}",(b-a).round(1),'3e',d['thirdperson_righthand']['scale'][0],'1e',d['firstperson_righthand']['scale'][0],'L1',round(max(b-a)*d['firstperson_righthand']['scale'][0],1))
