"""La maquette du portail : l'île coupée dans sa longueur, vue de côté. À gauche le camp des pirates, à droite l'arène de Pangolosse.

La coupe suit le chemin : tout tient dans une seule tranche. Écrit resourcepacks/termitaille-textures/assets/termitaille/maquette.json,
que maquettes.py (serveur) prend à la place du terrain réduit."""
import json, sys
from pathlib import Path
import numpy as np
ICI = Path(__file__).resolve().parent.parent
sys.path[:0] = [str(ICI / "terrain"), str(ICI.parent / "outils_ile")]
import fabriquer_ile as I
Z = np.load(ICI.parent / "terrain-termitaille.npz"); V, noms, coin = Z["volume"], [str(n) for n in Z["noms"]], [int(c) for c in Z["coin"]]
PZ, PY, PROF, BAS = 5.0, 3.0, 9, 34
lieux = sorted([(150, 0), (I.DEPART[1], I.DEPART[0]), (92, 0)] + [(q[1], q[0]) for q in (I.POUDRIERE, I.POUPONNIERE, I.JARDIN, I.MAGASINS, I.ARENE)] + [(-150, I.ARENE[0])])
vide = np.isin(V, [i for i, n in enumerate(noms) if n.split("[")[0] in ("air", "light", "cave_air")])
boue = np.isin(V, [i for i, n in enumerate(noms) if any(m in n for m in ("terracotta", "mud", "brown"))])
z0, n_l = 152, 62; cubes, sols = {}, {}
def met(a, b, d, c): cubes[a, b, d] = c
def boite(a, b):
    z = z0 - (a + .5) * PZ; x = np.interp(z, *zip(*lieux)); y = BAS + (b + .5) * PY
    i, j, k = round(y - coin[1]), round(z - coin[2]), round(x - coin[0])
    return slice(max(0, i - 1), max(0, i + 2)), slice(max(0, j - 2), max(0, j + 3)), slice(max(0, k - 3), max(0, k + 4))
n_h = min(46, int((V.shape[0] + coin[1] - BAS) / PY))
plein, terre = np.zeros((n_l, n_h), bool), np.zeros((n_l, n_h), bool)
for a in range(n_l):
    for b in range(n_h):
        q = vide[boite(a, b)]; plein[a, b] = q.size > 0 and q.mean() < .5
        t = boue[boite(a, b)]; terre[a, b] = t.size > 0 and t.mean() > .25
for a in range(n_l):
    haut = np.nonzero(plein[a])[0]
    if not len(haut): continue
    for b in range(int(haut[0]), int(haut[-1]) + 1):
        dehors = b == haut[-1]
        for d in range(PROF):
            if not plein[a, b]:
                if d < 2: met(a, b, d, "clair")
                continue
            met(a, b, d, "sable" if dehors else "brun" if terre[a, b] and (a + b) % 5 else "terre" if a > 24 else "clair" if (b + round(1.6 * np.sin(a / 9))) % 6 < 2 else "sable")
    for b in range(1, n_h):
        if plein[a, b - 1] and not plein[a, b]:
            sols.setdefault(a, []).append(b)
            if b <= haut[-1]:
                for d in range(PROF): met(a, b - 1, d, "taille")
def objet(lieu, formes, d=5):
    a = min(range(n_l), key=lambda k: abs(z0 - (k + .5) * PZ - lieu[1])); y = (lieu[2] if len(lieu) > 2 else 101) - BAS
    a, b = min(((k, b) for k in range(a - 1, a + 2) for b in sols.get(k, [])), key=lambda p: abs(p[1] * PY - y) + 2 * abs(p[0] - a))
    for u, v, p, c in formes: met(a + u, b + v, d + p, c)
    return a, b
objet((0, 128), [(x, y, 0, "bois") for x in (0,) for y in range(9)] + [(x, 9, 0, "planche") for x in range(-3, 6)] + [(5, y, 0, "sombre") for y in (6, 7, 8)] + [(x, y, 0, "clair") for x in (4, 5, 6) for y in (4, 5)], 4)   # la grue
objet((0, 112), [(x, y, 0, "noir") for x in range(1, 5) for y in (7, 8, 9)] + [(0, y, 0, "bois") for y in range(10)] + [(2, 8, 1, "neige"), (3, 8, 1, "neige")], 4)
tnt = [(x, y, p, "rouge" if y != 1 else "neige") for x in (0, 1, 2) for y in (0, 1, 2) for p in (0, 1)]
objet(I.POUDRIERE[:3], tnt)
oeufs = [(x, y, p, "neige") for x, h in ((-1, 2), (1, 3), (3, 1)) for y in range(h) for p in (0, 1)]
objet(I.POUPONNIERE[:3], oeufs)
champi = [(0, y, 0, "neige") for y in range(3)] + [(x, 3, p, "orange") for x in (-1, 0, 1) for p in (-1, 0, 1)] + [(3, 0, 0, "neige"), (3, 1, 0, "jaune")]
objet(I.JARDIN[:3], champi)
objet(I.MAGASINS[:3], [(x, y, p, "jaune") for x, h in ((-1, 1), (0, 3), (1, 2), (2, 1)) for y in range(h) for p in (0, 1)])
R = 3.4                                                                 # Pangolosse en boule, bien gros
boule = [(x, y + 3, p, "sable" if abs(p) >= 3 else ("orange", "jaune", "brun")[int((np.arctan2(y, x) / np.pi * 6 + (p % 2) * .5) % 3)]) for x in range(-4, 5) for y in range(-3, 5) for p in range(-3, 4) if x * x + y * y + p * p <= R * R]
objet(I.ARENE[:3], boule)
for a, bs in sols.items():
    for b in bs[:-1] if len(bs) > 1 else []:
        if a % 5 == 2:
            t = next((k for k in range(b, n_h) if plein[a, k]), None)
            if t: met(a, t - 1, 2, "lueur")
L = [[int(x), int(y), int(z), c] for (x, y, z), c in sorted(cubes.items())]
f = ICI / "resourcepacks/termitaille-textures/assets/termitaille/maquette.json"; f.parent.mkdir(parents=True, exist_ok=True)
f.write_text(json.dumps({"coupe": True, "cubes": L}, separators=(",", ":")), "utf8"); print("maquette :", n_l, "x", n_h, len(L), "cubes")
