"""Pangolosse : pangolin colossal aux écailles claires, mangeur de termites. Il se met en boule et rebondit."""
import math
from commun import *
M = Monstre("pangolosse", graine=7); matieres(M)
M.matiere("ecaille", [(176, 122, 58), (204, 150, 76), (228, 180, 104), (244, 208, 140), (254, 232, 178)], "os")
M.matiere("ecaille_b", [(150, 96, 44), (180, 122, 56), (206, 148, 76), (226, 174, 100)], "os")
M.matiere("peau_rose", [(196, 138, 116), (216, 162, 138), (234, 186, 162), (246, 208, 188)], "peau")
M.quadrupede(dos=26, avant=-12, arriere=13, ecart=9, cou=(0, 27, -17), tete=(0, 26, -25), queue=(0, 27, 21))
M.cube("chest", "poitrail", (-10, 13, -18), (20, 20, 16), "peau_rose", dessus=("ecaille_b", 11))
M.cube("body", "ventre", (-11, 12, -4), (22, 23, 13), "peau_rose", dessus=("ecaille_b", 13))
M.cube("hips", "croupe", (-10, 13, 7), (20, 21, 15), "peau_rose", dessus=("ecaille_b", 12))
def rang(g, i, z, R, cy, n=5, L=9, larg=8, ouvre=26):
    for k in range(n):
        a = (k - (n - 1) / 2) * (150 / n) + (15 if i % 2 else 0) * (n < 6); r = math.radians(a)
        x, y = R * math.sin(r), cy + R * math.cos(r)
        M.cube(g, f"ec_{g}_{i}_{k}", (x - larg / 2, y - 1, z), (larg, 2, L), "ecaille" if (i + k) % 2 else "ecaille_b", tourne=(-ouvre * math.cos(r), ouvre * math.sin(r), -a), pivot=(x, y, z), dessus=None)
for i, (g, z, R) in enumerate((("chest", -18, 11), ("chest", -12.5, 12.5), ("body", -6, 13.4), ("body", 0, 13.6), ("hips", 6, 13.2), ("hips", 11.5, 12.2), ("hips", 17, 10.6))): rang(g, i, z, R, 22, ouvre=20)
# queue large et longue, en trois morceaux
P = "hips"; prec = None
for i, (z, w, h, L) in enumerate(((21, 15, 11, 12), (32, 12, 8, 12), (43, 8, 6, 11))):
    n = "tail" if i == 0 else f"tail_{i}"
    if i: M.os(n, (0, 27 - 3 * i, z), prec)
    y = 21.5 - 2.5 * i
    M.cube(n, f"queue_{i}", (-w / 2, y, z - 1), (w, h, L), "peau_rose", dessus=("ecaille_b", h - 3))
    for j in range(2):
        for c in (-1, 0, 1): M.cube(n, f"ecq_{i}_{j}_{c}", (c * w / 3 - w // 3 / 2 - 1, y + h - .5 - abs(c) * 1.5, z + j * 5.5 - 1), (w // 3 + 2, 2, 7), "ecaille" if (i + j + c) % 2 else "ecaille_b", tourne=(-14, 0, -24 * c))
    prec = n
M.cube("tail_2", "bout", (-2, 17.5, 53), (4, 4, 5), "ecaille")
M.souple("tail", (0, 24, 32), raideur=60, amorti=8, bornes=(-20, 22)); M.souple("tail_1", (0, 21, 43), raideur=45, amorti=7, bornes=(-22, 22)); M.souple("tail_2", (0, 20, 57), raideur=36, amorti=6, bornes=(-24, 24))
# cou, tête fine, yeux nets
M.cube("neck", "cou", (-6, 18, -25), (12, 13, 9), "peau_rose", dessus=("ecaille_b", 5))
for k, x in enumerate((-6.5, -2.5, 1.5)): M.cube("neck", f"ec_cou_{k}", (x, 30.4, -26), (5, 2, 9), "ecaille" if k % 2 else "ecaille_b", tourne=(-16, 0, (1 - k) * 14))
M.cube("head", "crane", (-6, 19, -34), (12, 11, 10), "peau_rose", dessus=("ecaille_b", 3), motifs=[dessin([".nnn....nnn.", "nwwnn..nnwwn", "nwbbn..nbbwn", ".nnnn..nnnn."], {"n": ("noir", 0), "w": ("blanc", 2), "b": ("tnt" if "tnt" in M.matieres else "rouge", 2)}, v=3), dessin(["nwwn", "nbbn"], {"n": ("noir", 0), "w": ("blanc", 2), "b": ("rouge", 2)}, ["east", "west"], u=2, v=4)])
for k, x in enumerate((-5.5, -2, 1.5)): M.cube("head", f"ec_tete_{k}", (x, 29.6, -34.6), (4, 2, 11), "ecaille" if k % 2 == 0 else "ecaille_b", tourne=(-10, 0, (1 - k) * 12))
M.cube("head", "museau_1", (-4, 18.6, -41), (8, 8, 8), "peau_rose"); M.cube("head", "museau_2", (-2.5, 18.9, -48), (5, 5, 8), "peau_rose")
M.cube("head", "truffe", (-2, 20, -49), (4, 3, 1), "noir", gonfle=.2)
M.os("jaw", (0, 18.6, -36), "head"); M.cube("jaw", "machoire", (-2, 16.8, -46), (4, 2, 11), "peau_rose")
M.os("langue", (0, 18.6, -45), "jaw"); M.cube("langue", "langue", (-1, 18, -57), (2, 1, 12), "rouge")
for c, s in ((1, "_right"), (-1, "_left")): M.cube("head", "oreille" + s, (5.4 * c - 1, 22, -28), (2, 5, 3), "peau_rose", tourne=(0, 0, -20 * c))
M.membre("leg_front", 8, 9, "ecaille_b", haut=4, gonfle=.3); M.membre("foreleg", 7, 8, "ecaille", haut=1, bas=.5, dessous=("peau_rose", 3))
M.membre("leg_back", 9, 11, "ecaille_b", haut=4, gonfle=.3); M.membre("shin", 7, 8, "ecaille", haut=1, bas=.5); M.membre("hock", 6, 6, "peau_rose", haut=1, bas=.5)
M.pied("paw_front", 8, 9, "peau_rose", hauteur=4, talon=4); M.pied("paw_back", 8, 10, "peau_rose", hauteur=3, talon=4)
for J in M.jambes:
    n = J["chaine"][-1]; x, y, z = M.groupes[n]["pivot"]; av = "front" in n
    for k in (-1, 0, 1): M.cube(n, f"griffe_{n}_{k}", (x + k * 2.7 - 1, y - J["cheville"][1], z - (11 if av else 8)), (2, 3 if av else 2, 7 if av else 4), "corne", gonfle=.15)
# la boule : trois anneaux d'écailles, cachée hors de l'attaque
Rb = 21
M.os("boule", (0, Rb, 0), "root")
M.cube("boule", "coeur", (-13, Rb - 13, -13), (26, 26, 26), "ecaille_b")
for b, (x, w, R) in enumerate(((-6, 12, 19), (-13, 8, 17), (5, 8, 17), (-18, 6, 12), (12, 6, 12))):
    for k in range(8):
        a = k * 45 + (22.5 if b in (1, 2) else 0); e = int(R * .92) + 1
        M.cube("boule", f"b_{b}_{k}", (x, Rb + R - 3, -e / 2), (w, 3, e), "ecaille" if (k + b) % 2 else "ecaille_b", tourne=(a, 0, 0), pivot=(x + w / 2, Rb, 0))
        if b < 3: M.cube("boule", f"p_{b}_{k}", (x + 1, Rb + R - 2, -e / 2 - 1), (w - 2, 3, 5), "ecaille", tourne=(a, 0, 0), pivot=(x + w / 2, Rb, 0))
M.garde["boule*"] = .01; M.garde["langue*"] = .01
M.animer_quadrupede(lourdeur=.75, pas=4)
M.morsure("bite", 1.1)
g = M.taille; lib = {"pied_" + J["nom"]: None for J in M.jambes}
bas = M.groupes["body"]["pivot"][1]
M._attaque("langue_fouet", 1.3, [(0, {}), (.3, {"neck": (-14, 0, 0), "head": (12, 0, 0), "jaw": (12, 0, 0)}, arret), (.45, {"neck": (12, 0, 0), "head": (-10, 0, 0), "jaw": (20, 0, 0), "langue*": 2.}, elan), (.6, {"neck": (12, 8, 0), "head": (-10, 8, 0), "jaw": (20, 0, 0), "langue*": 1.8}), (.72, {"jaw": (6, 0, 0), "langue*": .01}), (1, {})], .45)
rassemble = {"body@": (0, 1, 4), "chest": (20, 0, 0), "neck": (40, 0, 0), "head": (50, 0, 0), "hips": (-30, 0, 0)}
petit = {**rassemble, "body*": .01, "body@": (0, Rb - bas, 0), "boule*": 1.}
M._entrer = [(0, {}), (.2, {"body@": (0, 2, 0), "neck": (-14, 0, 0), "head": (-10, 0, 0)}, arret), (.6, rassemble), (.68, {**petit, "boule": (0, 0, 0)}, droit), (.78, {**petit, "boule": (-22, 0, 0)}), (.9, {**petit, "boule": (0, 0, 0)}, elan)]
vrai = M.animation
M.animation = lambda n, d, f, b=False, t=False: vrai(n, d, lambda s: {**f(s), **(lib if s > .6 else {})}, b, t)
M.par_cles("boule_entrer", .9, M._entrer, tenir=True); del M.animation
M.animation("boule", .8, lambda t: {**petit, **lib, "boule": (360 * t / .8, 0, 0)}, boucle=True)
dos = lambda y, z, x=0: {"body@": (0, y, 0), "body": (x, 0, z), "hips": (-6, 0, 0)}
def agite(k): return {**dos(-9, 180, 4 * k), "neck": (6 + 3 * k, 8 * k, 0), "head": (4, -14 * k, 0), "jaw": (16, 0, 0), "langue*": .8, **{n: (22 * k * s, 0, 0) for n, s in (("leg_front_right", 1), ("leg_front_left", -1), ("leg_back_right", -1), ("leg_back_left", 1))}}
M._au_dessus_du_sol = lambda *a: None
cles_libres(M, "etourdi", 1.6, [(0, agite(1)), (.8, agite(-1)), (1.6, agite(1))], boucle=True)
cles_libres(M, "relever", 1., [(0, agite(1)), (.3, {**agite(-1), "body": (0, 0, 206)}), (.7, {**dos(-4, 360)}, elan), (.72, {"body@": (0, -4, 0), "body": (0, 0, 360)}, droit), (1., {"body": (0, 0, 360)})], jusqua=.7, tenir=True)
M.enregistrer(SORTIE / "pangolosse.bbmodel")
