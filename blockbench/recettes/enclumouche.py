"""Enclumouche : gros termite ailé au ventre d'enclume. Il plane, replie ses ailes et tombe."""
from commun import *
M = Monstre("enclumouche", graine=3); matieres(M)
M.genre, M.baisse, M.taille = "flottant", 0, 1.
M.os("root", (0, 0, 0)); M.os("body", (0, 26, 0), "root"); M.os("head", (0, 29, -9), "body")
M.cube("body", "thorax", (-8, 23, -9), (16, 11, 13), "chitine", dessus=("chitine_noire", 3))
M.cube("body", "bosse", (-6, 33, -7), (12, 3, 9), "chitine_noire")
M.cube("body", "abdomen_1", (-7, 22, 3), (14, 11, 7), "chitine_pale", dessus=("chitine", 4))
M.cube("body", "abdomen_2", (-6, 22, 9.6), (12, 10, 6), "chitine_pale", dessus=("chitine", 4))
M.cube("body", "abdomen_3", (-4, 23, 15), (8, 7, 4), "chitine")
# le ventre : une enclume de pierre polie
M.cube("body", "enclume_col", (-6, 17, -6), (12, 6, 14), "chitine_noire")
M.cube("body", "enclume", (-9, 10, -9), (18, 8, 20), "roche", dessous=("acier", 3))
M.cube("body", "corne_avant", (-5, 13, -14), (10, 4, 5), "roche"); M.cube("body", "corne_pointe", (-3, 14, -17), (6, 2, 3), "roche")
M.cube("body", "semelle", (-10, 9, -10), (20, 2, 22), "acier")
M.cube("head", "tete", (-6, 23, -19), (12, 11, 10), "chitine", dessous=("chitine_pale", 3), motifs=dessin(["nn........nn", ".nnn....nnn.", ".njj....jjn.", ".njj....jjn.", "..nn....nn.."], {"n": ("noir", 0), "j": ("lampe", 3)}, v=2))
M.paire("head", "machoire", (2, 21.6, -24), (3, 4, 7), "chitine_noire", tourne=(0, 16, 0)); M.paire("head", "croc", (1, 22, -27), (2, 2, 5), "os", tourne=(0, 34, 0))
for c, s in ((1, "_right"), (-1, "_left")):
    M.os("antenne" + s, (3.5 * c, 33.5, -16), "head", rot=(20, 0, -30 * c))
    M.cube("antenne" + s, "antenne" + s, (3.5 * c - .5, 33.5, -16.5), (1, 9, 1), "chitine_noire"); M.souple("antenne" + s, (3.5 * c, 42, -16), raideur=120, amorti=6, bornes=(-40, 40))
    for k, z, L, P, a in (("aile_avant", -3, 26, 10, -8), ("aile_arriere", 4, 20, 8, 14)):
        M.os(k + s, (6 * c, 34.5, z), "body")
        x = 6 if c > 0 else -6 - L
        M.cube(k + s, k + s, (x, 34.5, z - 3), (L, 1, P), "aile", tourne=(0, -a * c, 0), pivot=(6 * c, 35, z), motifs=dessin(["n" * L, "." * L, "." * L, ".n" * (L // 2), "." * L, "n" * L], {"n": ("chitine", 2)}, ["up", "down"]))
    for i, z in enumerate((-6, 1, 7)):
        M.os(f"patte_{i}" + s, (7 * c, 23, z), "body", rot=(0, 0, 34 * c))
        M.cube(f"patte_{i}" + s, f"cuisse_{i}" + s, (7 * c - 1, 15, z - 1), (2, 9, 2), "chitine_noire"); M.cube(f"patte_{i}" + s, f"griffe_{i}" + s, (7 * c - .5, 11, z - 2.4), (1, 5, 1), "os", tourne=(16, 0, 0))
M._au_dessus_du_sol = lambda *a: None
def ailes(a, b=None, rabat=0):
    b = a if b is None else b
    return {"aile_avant_right": (0, -rabat, -a), "aile_avant_left": (0, rabat, a), "aile_arriere_right": (0, -rabat, -b), "aile_arriere_left": (0, rabat, b)}
pat = lambda x, z: {f"patte_{i}{s}": (x * (1 - .3 * i), 0, z * c) for i in range(3) for c, s in ((1, "_right"), (-1, "_left"))}
def vol(d, n, pen, amp):
    return lambda t: {"body@": (.6 * sin(t / d), 1.6 * sin(t * n / d + .2), 0), "body": (pen, 0, 2 * sin(t / d)), "head": (-pen * .7 + 2 * sin(2 * t / d), 6 * sin(t / d), 0), **ailes(12 + amp * sin(t * n / d), 12 + amp * sin(t * n / d - .18)), **pat(10 + 5 * sin(t * 2 / d), 6)}
M.animation("idle", 2.4, vol(2.4, 6, 0, 34), boucle=True); M.animation("walk", 1.2, vol(1.2, 4, 12, 38), boucle=True); M.animation("run", .9, vol(.9, 3, 20, 42), boucle=True)
bat = lambda i: ailes(12 + (46 if i % 2 else -30))
M._attaque("chute", 2.2, [(0, {**bat(1)}), (.1, {"body@": (0, 6, 0), **bat(0), **pat(-20, 10)}), (.2, {"body@": (0, 14, 0), "body": (-8, 0, 0), **bat(1), **pat(-34, 14)}), (.3, {"body@": (0, 20, 0), "body": (-10, 0, 0), **bat(0), **pat(-44, 16)}),
    (.42, {"body@": (0, 24, 0), "body": (-4, 0, 0), "head": (20, 0, 0), **ailes(62), **pat(-60, 20)}, arret), (.5, {"body@": (0, 24, 0), "head": (24, 0, 0), **ailes(66, rabat=20), **pat(-60, 22)}),
    (.6, {"body@": (0, -9, 0), "head": (-10, 0, 0), **ailes(80, rabat=20), **pat(-70, 40)}, elan), (.65, {"body@": (0, -8, 0), "head": (14, 0, 0), **ailes(-16), **pat(-60, 46)}, arret), (.7, {"body@": (0, -9, 0), "head": (10, 0, 0), **ailes(-12), **pat(-60, 44)}),
    (.85, {"body@": (0, -6, 0), "head": (0, 8, 0), **bat(1), **pat(-20, 20)}), (.92, {"body@": (0, -2, 0), **bat(0)}), (1, {**bat(1)})], .6)
M._attaque("bite", 1.0, [(0, {**bat(1)}), (.3, {"body@": (0, 2, 5), "body": (-12, 0, 0), "head": (-14, 0, 0), **bat(0)}, arret), (.48, {"body@": (0, -3, -8), "body": (16, 0, 0), "head": (16, 0, 0), **bat(1)}, elan), (.7, {"body@": (0, -2, -5), "body": (8, 0, 0), **bat(0)}), (1, {**bat(1)})], .48)
M.par_cles("death", 1.7, [(0, {**ailes(20)}), (.2, {"body@": (0, 3, 3), "body": (-20, 0, 14), "head": (-24, 0, 0), **ailes(60)}, arret), (.75, {"body@": (0, -9, 0), "body": (8, 0, -6), "head": (26, 0, 0), **ailes(-20), **pat(20, 30)}, elan), (.9, {"body@": (0, -7.6, 0), "body": (4, 0, -8), "head": (18, 0, 0), **ailes(4), **pat(10, 30)}, arret), (1.1, {"body@": (0, -9, 0), "body": (0, 0, 0), "head": (34, 0, 12), **ailes(-24), **pat(20, 40)}), (1.7, {"body@": (0, -9, 0), "head": (38, 0, 16), **ailes(-26), **pat(24, 44)})], tenir=True)
M.enregistrer(SORTIE / "enclumouche.bbmodel")
