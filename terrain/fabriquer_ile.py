"""Fabrique le terrain de Termitaille : une carrière de pirates, une paroi soufflée, et derrière une termitière géante.

    python fabriquer_ile.py [--graine 7] [--sans-monde]

Repère : x vers l'est, z vers le sud. On arrive au sud, sur le quai ; l'arène est au nord, sous la grande butte.
"""
import argparse
import json

import numpy as np
from scipy import ndimage as ni

from chantier import C, ICI, N, NY, Chantier, bruit, le_long, pas

HAUT = 100                                                    # sol du camp (dernier bloc plein)
DEPART = (0, 134)
CAMP = (0, 100, 100, 30)
# les salles : x, z, sol, rayon, hauteur
POUDRIERE = (-34, 26, 92, 15, 13)
POUPONNIERE = (30, -4, 86, 18, 16)
JARDIN = (-30, -40, 79, 22, 21)
MAGASINS = (34, -72, 72, 17, 16)
ARENE = (-12, -122, 64, 27, 28)
SALLES = dict(poudriere=POUDRIERE, pouponniere=POUPONNIERE, jardin=JARDIN, magasins=MAGASINS, arene=ARENE)
PROFONDEURS = (.12, .5, .62, .75, 1.)
GALERIES = {   # (x, z, sol), demi-largeur, hauteur, profondeur au début et à la fin
    "breche": ([(0, 78, 100), (0, 62, 99), (-8, 52, 97), (-18, 42, 94), (-24, 36, 92)], 4.8, 9, 0, .1),
    "etais": ([(-22, 18, 92), (-10, 10, 91), (4, 4, 88), (14, 0, 86)], 4.8, 10, .15, .42),
    "couvain": ([(18, -16, 86), (6, -26, 83), (-8, -34, 80), (-12, -36, 79)], 4.8, 10, .5, .58),
    "champignons": ([(-14, -54, 79), (0, -62, 76), (14, -68, 73), (20, -70, 72)], 4.8, 10, .62, .7),
    "derniere": ([(28, -86, 72), (22, -100, 69), (14, -110, 66), (8, -114, 64)], 5.2, 11, .8, .95),
}
COLONNES = [(ARENE[0] + 14.5 * np.cos(np.radians(a)), ARENE[1] + 14.5 * np.sin(np.radians(a))) for a in (70, 142, 214, 286, 358)]
GRES = ["sandstone", "smooth_sandstone", "sandstone", "cut_sandstone", "smooth_sandstone"]
BLANC = ["diorite", "calcite", "diorite", "polished_diorite"]
FOND = ["stone", "andesite", "tuff", "stone"]
BASSE = ["tuff", "deepslate", "blackstone", "cobbled_deepslate"]
BOUE = ["white_terracotta", "smooth_sandstone", "packed_mud", "white_terracotta", "sandstone"]
BUTTE = ["terracotta", "packed_mud", "packed_mud", "orange_terracotta", "mud_bricks"]
PEAU = [["sandstone", "smooth_sandstone", "sandstone", "cut_sandstone"], ["sandstone", "packed_mud", "white_terracotta", "sandstone"], BOUE, ["white_terracotta", "smooth_sandstone", "white_terracotta", "packed_mud"]]
SOLS = [["sandstone", "gravel", "smooth_sandstone", "coarse_dirt"], ["packed_mud", "coarse_dirt", "sandstone", "packed_mud"], ["smooth_sandstone", "packed_mud", "sandstone", "white_terracotta"], ["smooth_sandstone", "packed_mud", "white_terracotta", "packed_mud"]]
BUCHE, POUTRE = "stripped_spruce_log[axis=y]", "stripped_spruce_log[axis={}]"
LANTERNE, POSEE = "lantern[hanging=true,waterlogged=false]", "lantern[hanging=false,waterlogged=false]"
CHAINE = "iron_chain[axis=y,waterlogged=false]"
MIEL, ROUGEOIE = "ochre_froglight[axis=y]", "shroomlight"
CLOTURE = "spruce_fence[east=false,north=false,south=false,waterlogged=false,west=false]"
BARIL = "barrel[facing=up,open=false]"


def carre(a, c, g):
    """Relief en marches carrées, comme sur la carrière de l'île principale."""
    return np.kron(np.random.default_rng(g).random((N // c + 1, N // c + 1)), np.ones((c, c)))[:N, :N] * a


def cone(X, Z, a, b, haut, large):
    """Une cheminée de termites : un cône bosselé, à la pointe arrondie."""
    d, t = np.hypot(X - a, Z - b), np.arctan2(Z - b, X - a)
    return haut * np.clip(1 - (d * (1 + .13 * np.sin(5 * t + a) + .07 * np.sin(11 * t + b)) / large), 0, 1) ** .8


BUTTES = [(-12, -122, 62, 32), (-34, -108, 40, 16), (12, -134, 44, 17), (-14, -148, 34, 14), (10, -104, 28, 13), (-38, -134, 30, 13), (34, -72, 26, 15), (50, -84, 16, 9), (-30, -40, 30, 18), (-48, -52, 18, 10), (30, -4, 20, 13), (-12, -62, 14, 8), (44, 12, 12, 7), (-52, -20, 13, 7), (12, -44, 11, 6)]


def montagne(ch, g):
    c = np.arange(N) - C
    Z, X = np.meshgrid(c, c, indexing="ij")
    axe, _, _ = le_long(X, Z, [(0, 128, 0), (0, 96, 0), (-14, 44, 0), (4, -4, 0), (-6, -44, 0), (8, -76, 0), ARENE[:3], (-14, -136, 0)])
    large = 50 - 24 * pas((Z - 108) / 34) + 6 * bruit((N, N), 55, g + 1, 2) + 3 * bruit((N, N), 18, g + 2, 2)
    d = large - axe
    d = np.where(np.hypot(X, Z - 132) < 11, np.maximum(d, 11 - np.hypot(X, Z - 132)), d)
    for a, b, _, k, _ in SALLES.values(): d = np.maximum(d, k + 13 - np.hypot(X - a, Z - b) + 3 * bruit((N, N), 14, g + 8, 2))
    for P, *_ in GALERIES.values(): d = np.maximum(d, 17 - le_long(X, Z, P)[0])
    m = ni.gaussian_filter((d > 0).astype(float), 1.6) > .5
    l, _ = ni.label(m)
    m = l == l[C, C]
    m[:4] = m[-4:] = m[:, :4] = m[:, -4:] = False
    d = ni.distance_transform_edt(m)
    u = 3 * np.floor((8.5 + 6 * bruit((N, N), 34, g + 3, 2) * (d > 6) + carre(7, 6, g + 4) - 9 * np.exp(-d / 7)) / 3)
    h = HAUT + 4 + np.clip(u, 0, 26)
    rc = np.hypot(X / 1.12, Z - CAMP[1])                                        # la fosse du camp : trois gradins carrés
    rq = np.maximum(np.abs(X) / 1.15, np.abs(Z - CAMP[1]))
    bord = np.minimum(rc, rq * 1.12) + carre(3.2, 5, g + 5)
    h = np.where(bord < 41, np.minimum(h, HAUT + 11), h); h = np.where(bord < 37, np.minimum(h, HAUT + 7), h); h = np.where(bord < 33, np.minimum(h, HAUT + 3), h); h = np.where(bord < 30, HAUT, h)
    nord = (np.abs(X) < 30) & (Z < 75) & (Z > 50)                               # la paroi soufflée : haute et droite
    h = np.where(nord, np.maximum(h, HAUT + 20 + 3 * np.round(carre(2, 6, g + 6))), h)
    h = np.where((np.abs(X) < 9) & (Z > 118), HAUT, h)
    for a, b, s, r, k in SALLES.values():                                       # au moins six blocs de roche au-dessus de chaque salle
        h = np.where((np.hypot(X - a, Z - b) < r + 5) & (Z < 60), np.maximum(h, s + k + 7), h)
    for P, _, k, _, _ in list(GALERIES.values())[1:]:
        D, H, _ = le_long(X, Z, P); h = np.where((D < 10) & (Z < 60), np.maximum(h, H + k + 7), h)
    couverture = np.zeros((N, N))
    for a, b, k, w in BUTTES:
        couverture = np.maximum(couverture, cone(X, Z, a, b, k, w))
    sol = np.where(m, np.round(h), 0).astype(int)
    haut = np.where(m, np.minimum(np.round(h + couverture), NY - 8), 0).astype(int)
    fond = np.interp(Z, [-150, -110, -60, 0, 50, 100, 140], [44, 42, 50, 62, 70, 76, 88])
    bas = fond - 18 * (1 - np.exp(-d / 13)) - 10 * np.clip(bruit((N, N), 16, g + 7, 2), 0, 2) * np.clip(d / 20, 0, 1) + 22 * np.exp(-d / 5)
    bas = np.minimum(np.clip(np.round(ni.gaussian_filter(bas, .7)), 6, None).astype(int), sol - 5)
    Y = np.arange(NY)[:, None, None]
    plein = (Y <= haut) & (Y >= bas) & m
    y, z, x = np.nonzero(plein)
    q, rel = ch.r.normal(0, 1.2, len(y)), y - HAUT
    G = {k: ch.melange(y, z, x, v, 5, .3) for k, v in dict(g=GRES, b=BLANC, f=FOND, n=BASSE, t=BUTTE).items()}
    v = np.where(rel > -13 + q, np.where((rel % 14 >= 8) & (rel % 14 <= 10), G["b"], G["g"]), np.where(rel > -34 + 2 * q, G["f"], G["n"]))
    ch.V[plein] = np.where(y > sol[z, x], G["t"], v)
    # quelques touffes sèches sur les gradins
    return m, haut, sol, d


def dans(P, demi, h, y, z, x):
    D, H, L = le_long(x[0], z[0], P)
    H = np.round(H)
    return np.hypot(D[None] / demi, np.clip((y - H - 1 - h * .45) / (h * .55), 0, None)), D, H, L


def creuser(ch, g):
    vide, prof = np.zeros(ch.V.shape, bool), np.zeros(ch.V.shape, np.float32)
    B = bruit((NY, N, N), 10, g + 20, 2).astype(np.float32) * .15

    def ajoute(S, dedans, p):
        n = dedans & ~vide[S]
        vide[S] |= dedans
        prof[S][n] = np.broadcast_to(p, dedans.shape)[n]
    for nom, (P, demi, h, p0, p1) in GALERIES.items():
        S, y, z, x = ch.zone(min(p[0] for p in P) - 9, max(p[0] for p in P) + 9, min(p[2] for p in P) - 2, max(p[2] for p in P) + h + 3, min(p[1] for p in P) - 5, max(p[1] for p in P) + 5)
        q, D, H, L = dans(P, demi, h, y, z, x)
        ajoute(S, (q + B[S] < 1) & (y > H), p0 + (p1 - p0) * L / L.max())
    for (nom, (a, b, s, r, h)), p in zip(SALLES.items(), PROFONDEURS):
        S, y, z, x = ch.zone(a - r - 6, a + r + 6, s, s + h + 6, b - r - 6, b + r + 6)
        d = np.hypot(x - a, z - b)
        if nom == "arene":                                                      # un mur droit et lisse jusqu'à 14 blocs : il rebondit dessus
            dedans = (d < r) & (y > s) & (np.hypot(d / r, np.clip((y - s - 14) / (h - 14), 0, None)) < 1)
        else:
            dedans = (np.sqrt((d / r) ** 2 + np.clip((y - s - 1 - h * .3) / (h * .7), 0, None) ** 2) + B[S] * .6 < 1) & (y > s)
        ajoute(S, dedans, p)
    vide[:, :, :] &= ~((np.arange(NY)[:, None, None] <= HAUT) & (np.arange(N)[None, :, None] - C > 84))
    return vide, prof


def habiller(ch, vide, prof):
    S = tuple(slice(max(0, a.min() - 5), a.max() + 6) for a in np.nonzero(vide))
    v = vide[S]
    dist, idx = ni.distance_transform_edt(~v, return_indices=True)
    p = prof[S][tuple(idx)]
    y, z, x = np.meshgrid(*[np.arange(s.start, s.stop) for s in S], indexing="ij")
    peau = (dist > 0) & (dist < 4.2) & (ch.V[S] > 0)
    etage = np.digitize(p + ch.r.normal(0, .05, p.shape), (.2, .4, .8))
    sous = np.zeros_like(v); sous[:-1] = v[1:] & ~v[:-1]
    for k in range(4):
        for masque, blocs in ((peau & ~sous, PEAU[k]), (sous & (ch.V[S] > 0), SOLS[k])):
            i = masque & (etage == k)
            ch.V[S][i] = ch.melange(y[i], z[i], x[i], blocs, 6, .06)
    ch.V[vide] = 0
    return S, sous, dist, etage


def le_long_de(P, depart, pas_):
    for (a, b, s), (c, e, t) in zip(P[:-1], P[1:]):
        L = np.hypot(c - a, e - b); ux, uz = (c - a) / L, (e - b) / L
        for k in np.arange(depart, L - 1, pas_):
            yield a + ux * k, b + uz * k, round(s + (t - s) * k / L), ux, uz


def sol_ici(ch, x, y, z, port=6):
    """Hauteur libre juste au-dessus du sol, en partant de y."""
    y = int(y) + 3
    for _ in range(port + 3):
        if ch.V[y - 1, int(z) + C, int(x) + C] and not ch.V[y, int(z) + C, int(x) + C]:
            return y
        y -= 1
    return None


def etais(ch, vide):
    """Les étais des pirates : deux poteaux, une poutre, une lanterne. Ils s'espacent, puis plus rien que la termitière."""
    for nom, n0 in (("breche", 99), ("etais", 3)):
        P, demi, h, _, _ = GALERIES[nom]
        for n, (x, z, s, ux, uz) in enumerate(le_long_de(P, 3, 6)):
            if n >= n0: break
            nx, nz, axe = -uz, ux, "x" if abs(ux) < abs(uz) else "z"
            casse = nom == "etais" and n == 2
            for c in (-1, 1):
                X, Z_ = round(x + c * nx * 4), round(z + c * nz * 4)
                for y in range(s + 1, s + (4 if casse and c > 0 else 7)): ch.un(X, y, Z_, BUCHE)
            if casse: continue
            for t in np.linspace(-5, 5, 23): ch.un(round(x + t * nx), s + 7, round(z + t * nz), POUTRE.format(axe))
            for t in (-3, 3): ch.un(round(x + t * nx), s + 6, round(z + t * nz), POUTRE.format(axe), True)
            ch.un(round(x), s + 6, round(z), LANTERNE)
    # les rails suivent la galerie jusqu'à la poudrière
    P = [(0, 112, 100), (0, 78, 100)] + GALERIES["breche"][0][1:]
    avant = None
    for x, z, s, ux, uz in le_long_de(P, 0, .5):
        c = (round(x) + 2, round(z))
        if c == avant: continue
        y = sol_ici(ch, c[0], s, c[1])
        if y: ch.un(c[0], y, c[1], "rail[shape=north_south,waterlogged=false]" if abs(uz) >= abs(ux) * .7 or z > 76 else "rail[shape=east_west,waterlogged=false]", True)
        avant = c


def alveoles(ch, S, sous, dist, etage):
    """Les murs de la termitière : des trous ronds, certains pleins de miel qui éclaire."""
    y, z, x = np.nonzero((dist > .5) & (dist < 1.6) & (etage >= 2) & ~sous & (ch.V[S] > 0))
    ordre, pose = ch.r.permutation(len(y)), np.zeros(dist.shape, bool)
    n = 0
    for k in ordre:
        a, b, c = y[k], z[k], x[k]
        if pose[a, b, c]: continue
        pose[max(0, a - 3):a + 4, max(0, b - 3):b + 4, max(0, c - 3):c + 4] = True
        if np.hypot(c + S[2].start - C - ARENE[0], b + S[1].start - C - ARENE[1]) < 36: continue      # l'arène garde des murs lisses
        n += 1
        if n % 4 == 0: ch.V[S][a, b, c] = ch.b(MIEL)
        else:
            ch.V[S][a, b, c] = ch.b("brown_terracotta")


def disque(ch, x, y, z, r, bloc, vide=False, trou=0):
    for a in range(-int(r) - 1, int(r) + 2):
        for b in range(-int(r) - 1, int(r) + 2):
            if trou <= np.hypot(a, b) <= r + .25: ch.un(x + a, y, z + b, bloc, vide)


def boule(ch, x, y, z, r, blocs, aplati=1.):
    S, Y, Z_, X = ch.zone(x - r - 1, x + r + 1, y - r - 1, y + r + 1, z - r - 1, z + r + 1)
    ch.met(S, np.sqrt((X - x) ** 2 + (Z_ - z) ** 2 + ((Y - y) / aplati) ** 2) < r + .2, blocs, Y, Z_, X)


def caisse_tnt(ch, x, y, z):
    """Une caisse qui ressemble à de la TNT, mais que personne ne peut allumer."""
    ch.un(x, y, z, "red_concrete")


def pile(ch, x, y, z, n, r):
    for k in range(n):
        a, b = x + int(r.integers(-1, 2)), z + int(r.integers(-1, 2)); h = sol_ici(ch, a, y, b, 3)
        if h: ch.un(a, h, b, ["red_concrete", BARIL, "red_concrete", "spruce_planks"][k % 4])


def grue(ch, x, y, z, sens, h=13, bras=11):
    for a, b in ((0, 0), (1, 0), (0, 1), (1, 1)):
        for k in range(h): ch.un(x + a, y + k, z + b, BUCHE)
    for k in range(-4, bras + 1):
        for a in (0, 1): ch.un(x + sens * k + (sens < 0), y + h, z + a, POUTRE.format("x"))
    for k in range(1, 5):
        ch.un(x + sens * k + (sens < 0), y + h - 5 + k, z, POUTRE.format("x"))
    bx = x + sens * (bras - 1)
    for k in range(1, 7): ch.un(bx, y + h - k, z, CHAINE)
    for a in (-1, 0, 1):
        for b in (-1, 0, 1):
            for k in (7, 8): ch.un(bx + a, y + h - k, z + b, "smooth_sandstone")
    for a in (0, 1):
        for b in (0, 1): ch.un(x - sens * 4 + a, y + h - 1, z + b, "polished_andesite")
    ch.un(x + sens * 3, y + h - 1, z + 1, LANTERNE)


def cabane(ch, x, y, z, w, p, r):
    ch.boite(x, x + w, y - 1, y - 1, z, z + p, "spruce_planks")
    ch.boite(x, x + w, y, y + 4, z, z + p, "spruce_planks"); ch.boite(x + 1, x + w - 1, y, y + 4, z + 1, z + p - 1, "air")
    for a in (x, x + w):
        for b in (z, z + p):
            for k in range(6): ch.un(a, y + k, b, BUCHE)
    m = p // 2
    for k in range(m + 2):
        for a in range(x - 1, x + w + 2):
            for c, f in ((z - 1 + k, "south"), (z + p + 1 - k, "north")):
                ch.un(a, y + 4 + k, c, f"dark_oak_stairs[facing={f},half=bottom,shape=straight,waterlogged=false]" if c != z + m or p % 2 else "dark_oak_planks")
        if k > 1:
            for a in (x, x + w):
                for c in range(z + k, z + p - k + 1): ch.un(a, y + 3 + k, c, "spruce_planks", True)
    c = z + m
    ch.boite(x + w // 2, x + w // 2 + 1, y, y + 2, z + p, z + p, "air")
    for a in (x + 2, x + w - 2): ch.un(a, y + 2, z + p, "glass")
    ch.un(x + w // 2, y + 3, z + p + 1, LANTERNE); ch.un(x + 1, y + 3, z + 1, POSEE)
    ch.boite(x + 1, x + 1, y, y + 2, z + 1, z + 1, BARIL); ch.un(x + w - 1, y, z + 1, "crafting_table"); ch.un(x + w - 1, y, z + 2, BARIL)


def drapeau(ch, x, y, z, h):
    for k in range(h): ch.un(x, y + k, z, BUCHE)
    motif = ["#########", "##ooooo##", "##o#o#o##", "##ooooo##", "###ooo###", "#o#####o#", "##o###o##", "#########"]
    for j, l in enumerate(motif):
        for i, k in enumerate(l): ch.un(x + 1 + i, y + h - 1 - j, z, "white_wool" if k == "o" else "black_wool")


def wagonnet(ch, x, y, z, charge):
    ch.boite(x - 1, x + 1, y, y, z - 1, z + 2, "polished_deepslate_slab[type=top,waterlogged=false]")
    ch.boite(x - 1, x + 1, y + 1, y + 1, z - 1, z + 2, "iron_block"); ch.boite(x, x, y + 1, y + 1, z, z + 1, charge); ch.boite(x, x, y + 2, y + 2, z, z + 1, charge)


def camp(ch, r):
    y = HAUT + 1
    a, b, _, R = CAMP                                                           # un dallage taillé, des joints clairs
    for x in range(-34, 35):
        for z in range(64, 134):
            if ch.lit(x, HAUT, z) != "air" and ch.lit(x, y, z) == "air":
                q = r.random()
                ch.un(x, HAUT, z, "smooth_sandstone" if (x % 6 == 0 or z % 6 == 0) else ["cut_sandstone", "sandstone", "gravel", "sandstone"][int(q * 4)] if q < .92 else "coarse_dirt")
    grue(ch, -20, y, 104, 1); grue(ch, 21, y, 84, -1, 15, 10)
    cabane(ch, 14, y, 100, 8, 7, r); cabane(ch, -27, y, 84, 7, 6, r)
    drapeau(ch, 9, y, 114, 17)
    wagonnet(ch, 2, y, 96, "smooth_sandstone"); wagonnet(ch, 2, y, 87, "red_concrete")
    # le feu et ses bancs
    ch.un(-8, y, 108, "campfire[facing=north,lit=true,signal_fire=false,waterlogged=false]")
    for x, z, f in ((-8, 105, "south"), (-7, 105, "south"), (-8, 111, "north"), (-7, 111, "north"), (-11, 108, "east"), (-5, 108, "west")):
        ch.un(x, y, z, f"spruce_stairs[facing={dict(south='north', north='south', east='west', west='east')[f]},half=bottom,shape=straight,waterlogged=false]")
    # blocs taillés prêts à partir, réserves
    for x, z, h in ((-14, 92, 3), (-12, 96, 2), (12, 90, 3), (9, 112, 2), (-18, 118, 2), (24, 94, 3)): ch.boite(x, x + 2, y, y + h - 1, z, z + 2, ["smooth_sandstone", "cut_sandstone", "smooth_sandstone"])
    for x, z, n in ((-6, 80, 9), (9, 80, 9), (-24, 98, 7), (20, 112, 6), (-3, 122, 5)): pile(ch, x, y, z, n, r)
    for x, z in ((-7, 126), (7, 126), (-7, 116), (-14, 86), (8, 104), (-26, 106), (26, 104), (12, 78), (-12, 78), (-16, 112), (16, 116)):
        if ch.V[HAUT, z + C, x + C]:
            for k in range(3): ch.un(x, y + k, z, CLOTURE, True)
            ch.un(x, y + 3, z, POSEE, True)
    # le quai
    ch.boite(-6, 6, HAUT, HAUT, 124, 142, "spruce_planks")
    for x in (-6, 6):
        for z in range(124, 143, 3):
            for k in range(-3, 3): ch.un(x, HAUT + k, z, BUCHE)
        for z in range(124, 143):
            ch.un(x, HAUT + 1, z, CLOTURE, True)
    for x in range(-6, 7): ch.un(x, HAUT + 1, 142, CLOTURE, True)
    for x in (-6, 6): ch.un(x, HAUT + 3, 142, POSEE)


def breche(ch, vide, r):
    """La paroi que les pirates ont fait sauter : une étoile noircie, des gravats, des poutres de travers."""
    S, y, z, x = ch.zone(-16, 16, HAUT + 1, HAUT + 22, 70, 80)
    t = np.arctan2(y - HAUT - 5, x); d = np.hypot(x, (y - HAUT - 5))
    etoile = d < 7.2 + 1.9 * np.sin(7 * t) + 1.1 * np.sin(13 * t)
    ch.V[S][etoile & (z > 71)] = 0
    bord = (d < 10.5 + 2.6 * np.sin(7 * t)) & ~etoile & (ch.V[S] > 0)
    ch.met(S, bord, ["packed_mud", "gray_terracotta", "brown_terracotta", "tuff"], y, z, x)
    for _ in range(80):
        a, b = r.normal(0, 7), 77 + abs(r.normal(0, 5))
        if abs(a) < 3.4: continue
        h = sol_ici(ch, a, HAUT + 1, b, 3)
        if h: ch.un(a, h, b, ["sandstone", "cobblestone", "packed_mud", "sandstone_slab[type=bottom,waterlogged=false]"][int(r.integers(4))])
    ch.fil((-9, HAUT + 1, 80), (-5, HAUT + 9, 75), BUCHE); ch.fil((9, HAUT + 1, 79), (6, HAUT + 7, 75), BUCHE)


def poudriere(ch, r):
    a, b, s, R, h = POUDRIERE
    for x, z, n in ((-10, 3, 12), (-9, -5, 10), (-4, -11, 12), (4, 10, 9), (9, -8, 6)): pile(ch, a + x, s + 1, b + z, n, r)
    for i, (x, z) in enumerate(((-11, -1), (-6, -9), (-3, -12))):
        ch.boite(a + x, a + x + 2, s + 1, s + 3, b + z, b + z + 2, "red_concrete"); ch.boite(a + x, a + x + 2, s + 2, s + 2, b + z, b + z + 2, "white_concrete")
    for x, z in ((-7, 7), (7, 6), (6, -7), (-7, -5)):
        for k in range(1, h):
            if ch.V[s + k, b + z + C, a + x + C]: break
            ch.un(a + x, s + k, b + z, BUCHE)
        ch.un(a + x + (1 if x < 0 else -1), s + 6, b + z, POUTRE.format("x")); ch.un(a + x + (1 if x < 0 else -1), s + 5, b + z, LANTERNE)
    ch.boite(a - 1, a + 2, s + 1, s + 1, b - 1, b, "spruce_planks"); ch.un(a, s + 2, b, POSEE)


def pouponniere(ch, r):
    a, b, s, R, h = POUPONNIERE
    for k in range(22):                                                         # des grappes d'œufs pâles, au pied des murs
        t, d = r.random() * 2 * np.pi, R * (.72 + .16 * r.random())
        x, z = a + d * np.cos(t), b + d * np.sin(t); y = sol_ici(ch, x, s + 1, z)
        if not y: continue
        q = 1.1 + r.random() * 1.1
        boule(ch, round(x), y + q * .6, round(z), q, ["white_terracotta", "calcite", "bone_block[axis=y]", "white_terracotta"], 1.35)
        if k % 2: ch.un(round(x), int(y + q * .6), round(z), MIEL)
    for x, z in ((0, 0), (5, 3), (-4, 4)):                                       # le berceau du milieu
        boule(ch, a + x, s + 2, b + z, 2.2, ["white_terracotta", "calcite", "white_terracotta"], 1.4); ch.un(a + x, s + 5, b + z, MIEL)


def champignon(ch, x, y, z, h, R, rouge):
    for k in range(h): ch.un(x, y + k, z, "mushroom_stem[down=true,east=true,north=true,south=true,up=true,west=true]")
    if h > 7:
        for a, b in ((1, 0), (0, 1), (1, 1)):
            for k in range(h): ch.un(x + a, y + k, z + b, "mushroom_stem[down=true,east=true,north=true,south=true,up=true,west=true]")
    b = ("red" if rouge else "brown") + "_mushroom_block[down=true,east=true,north=true,south=true,up=true,west=true]"
    disque(ch, x, y + h, z, R, b, True); disque(ch, x, y + h + 1, z, R * .7, b, True); disque(ch, x, y + h - 1, z, R + .6, b, True, R - .3); disque(ch, x, y + h - 1, z, 1.5, ROUGEOIE, True)


def jardin(ch, r):
    a, b, s, R, h = JARDIN
    S, y, z, x = ch.zone(a - R, a + R, s, s, b - R, b + R)
    d = np.hypot(x - a, z - b)
    ch.V[S][(d < R + 1) & (ch.V[S] > 0) & (np.abs(np.sin(d * .9)) > .5)] = ch.b("podzol[snowy=false]")
    for x, z, k, q, rouge in ((-11, -8, 11, 5.2, 0), (9, -12, 9, 4.3, 1), (-14, 6, 8, 3.8, 1), (12, 5, 10, 4.6, 0), (-2, 13, 7, 3.4, 0), (2, -4, 12, 5.6, 1), (-6, -16, 6, 2.8, 0), (15, -4, 5, 2.4, 0), (-17, -2, 5, 2.4, 0)):
        champignon(ch, a + x, s + 1, b + z, k, q, rouge)
    for _ in range(110):
        t, d = r.random() * 6.28, R * r.random() ** .5
        x, z = a + d * np.cos(t), b + d * np.sin(t); y = sol_ici(ch, x, s + 1, z, 3)
        if y and ch.lit(x, y - 1, z) == "podzol": ch.un(x, y, z, "brown_mushroom" if r.random() < .6 else "red_mushroom", True)


def magasins(ch, r):
    """Ce que la colonie a pris aux pirates : du bois, des outils, des roues, rangés par taille."""
    a, b, s, R, h = MAGASINS
    for k, t in enumerate(np.radians((20, 65, 110, 155, 200, 290))):
        x, z = a + 11.5 * np.cos(t), b + 11.5 * np.sin(t); y = s + 1
        for i in range(5 - k % 2):
            for j in range(3): 
                for l in range(3): ch.un(round(x) + j - 1, y + i, round(z) + l - 1, [["stripped_oak_log[axis=x]"], ["hay_block[axis=y]"], ["spruce_planks"], [BARIL], ["stripped_spruce_log[axis=z]"], ["smooth_sandstone"]][k][0])
        ch.un(round(x), y + 5 - k % 2, round(z), MIEL)
    for x, z in ((0, 0), (0, 5), (-5, -2)):
        for k in range(1, h + 1):
            if ch.V[s + k, b + z + C, a + x + C]: break
            disque(ch, a + x, s + k, b + z, 1.4 if 3 < k < h - 3 else 2.2, "packed_mud" if k % 3 else "terracotta", True)
        ch.un(a + x + 2, s + 5, b + z, MIEL)


def arene(ch, r):
    a, b, s, R, h = ARENE
    S, y, z, x = ch.zone(a - R - 4, a + R + 4, s, s + h, b - R - 4, b + R + 4)
    d, t = np.hypot(x - a, z - b), np.degrees(np.arctan2(z - b, x - a)) % 360
    fond = (y == s) & (d < R + .5)
    ch.V[S][fond] = ch.melange(y[fond], z[fond], x[fond], ["smooth_sandstone", "sandstone", "smooth_sandstone", "white_terracotta"], 6, .3)
    for q in (6, 13, 20): ch.V[S][fond & (np.abs(d - q) < .6)] = ch.b("cut_sandstone")
    ch.V[S][fond & (d < 3)] = ch.b("polished_diorite")
    mur = (d >= R) & (d < R + 3) & (y > s) & (y <= s + 15) & (ch.V[S] > 0)
    ch.V[S][mur] = ch.melange(y[mur], z[mur], x[mur], ["smooth_sandstone", "white_terracotta", "smooth_sandstone", "sandstone"], 6, .1)
    ch.V[S][mur & (d < R + 1.6) & np.isin(y - s, (1, 7, 14))] = ch.b("mud_bricks")
    ch.V[S][mur & (d < R + 1.6) & (y - s == 10) & (t % 18 < 3)] = ch.b(MIEL)
    for q in range(16):                                                         # les traces de ses rebonds : la pierre éclatée en rond
        c, k = np.radians(r.random() * 360), s + 2 + r.integers(0, 3)
        e = np.sqrt((x - a - R * np.cos(c)) ** 2 + (z - b - R * np.sin(c)) ** 2 + (y - k) ** 2)
        ch.V[S][mur & (e < 2.9)] = ch.b("cracked_mud" if False else "packed_mud"); ch.V[S][mur & (e < 1.5)] = ch.b("brown_terracotta")
    for x0, z0 in COLONNES:
        e = np.hypot(x - x0, z - z0)
        col = (y > s) & (ch.V[S] == 0)
        large = np.where(y - s < 2, 2.7, np.where(y - s > 16, 2.2 + (y - s - 16) * .28, 2.1))
        c = col & (e < large)
        ch.V[S][c] = np.where((y[c] - s) % 6 == 0, ch.b("mud_bricks"), ch.melange(y[c], z[c], x[c], ["terracotta", "white_terracotta", "packed_mud"], 3, .1))
        ch.V[S][c & (y - s == 6) & (e > 1.3)] = ch.b(MIEL)
    for k in range(60):                                                         # des carapaces vides, au pied des murs seulement
        c, q = r.random() * 6.28, R - 1.2 - r.random() * 1.5
        ch.un(a + q * np.cos(c), s + 1, b + q * np.sin(c), ["bone_block[axis=x]", "orange_carpet", "white_carpet", "brown_carpet"][int(r.integers(1, 4))], True)
    S2, y, z, x = ch.zone(a - 9, a + 9, s + h - 6, s + h + 3, b - 9, b + 9)
    ch.V[S2][(np.hypot(x - a, z - b) < 7) & (ch.V[S2] > 0) & (y < s + h + 2) & (np.hypot(x - a, z - b) % 3 < 1.4)] = ch.b(MIEL)
    # deux niches pour le trésor, dans le mur du nord
    for c in (250, 290):
        for q in np.arange(R - 1, R + 3.4, .5):
            for w in (-1, 0, 1):
                x0, z0 = a + q * np.cos(np.radians(c)) - w * np.sin(np.radians(c)), b + q * np.sin(np.radians(c)) + w * np.cos(np.radians(c))
                for k in (1, 2, 3): ch.un(round(x0), s + k, round(z0), "air")
                ch.un(round(x0), s, round(z0), "mud_bricks")


# ============================================================ la lumière (reprise de Clignombre)
LUEURS = {"lantern": 15, "ochre_froglight": 15, "shroomlight": 15, "campfire": 15}
AJOURES = ("air", "light", "lantern", "carpet", "glass", "chain", "stairs", "slab", "fence", "barrier", "water", "campfire", "rail", "brown_mushroom", "red_mushroom", "dead_bush")


def clarte(ch, S):
    base = [n.split("[")[0] for n in ch.noms]
    passe = np.array([any(k in b for k in AJOURES) and "_mushroom_block" not in b and "froglight" not in b and b != "shroomlight" for b in base])[ch.V[S]]
    L = np.array([int(n.split("level=")[1].split(",")[0].rstrip("]")) if b == "light" else LUEURS.get(b, 0) for n, b in zip(ch.noms, base)], np.int8)[ch.V[S]]
    for _ in range(14):
        v = np.zeros_like(L)
        for axe in range(3):
            a, b = [slice(None)] * 3, [slice(None)] * 3
            a[axe], b[axe] = slice(1, None), slice(None, -1); a, b = tuple(a), tuple(b)
            np.maximum(v[a], L[b], out=v[a]); np.maximum(v[b], L[a], out=v[b])
        v -= 1; v[~passe] = 0
        np.maximum(L, v, out=L)
    return L, passe


def eclaircir(ch, vide):
    """De la lumière invisible : on doit bien voir partout où l'on marche (règle du créateur)."""
    S = tuple(slice(max(0, a.min() - 3), a.max() + 4) for a in np.nonzero(vide))
    V, lum = ch.V[S], ch.b("light[level=15,waterlogged=false]")
    for tour in range(12):
        libre = np.isin(V, [0, lum])
        debout = libre & vide[S]; debout[1:] &= ~libre[:-1]
        L, _ = clarte(ch, S)
        sombre = debout & (L < 12) | libre & vide[S] & (L < 9)
        if sombre.sum() < 80: break
        y, z, x = np.nonzero(sombre)
        manque = ni.uniform_filter(sombre.astype(np.float32), 9)[y, z, x] + ch.r.random(len(y)) * .001
        pris = np.zeros(V.shape, bool)
        for k in np.argsort(-manque):
            a, b, c = y[k], z[k], x[k]
            if pris[a, b, c]: continue
            h = a + 2 if debout[a, b, c] and libre[a + 1, b, c] and libre[a + 2, b, c] else a
            if V[h, b, c] == 0: V[h, b, c] = lum
            pris[max(0, a - 3):a + 4, max(0, b - 3):b + 4, max(0, c - 3):c + 4] = True
    print("lumières :", int((V == lum).sum()), "; clarté où l'on marche, 2 % les plus sombres :", int(np.percentile(L[debout], 2)), "; milieu", round(float(L[debout].mean()), 1))


def fabriquer(g):
    ch = Chantier(g + 100)
    m, haut, sol, d = montagne(ch, g + 5)
    vide, prof = creuser(ch, g)
    Y, Z = np.arange(NY)[:, None, None], np.arange(N)[None, :, None] - C
    print("creux trop près du jour :", int((vide & (Y > haut - 4) & (Z < 66)).sum()))
    S, sous, dist, etage = habiller(ch, vide, prof)
    r = np.random.default_rng(g)
    alveoles(ch, S, sous, dist, etage)
    camp(ch, r); breche(ch, vide, r)
    poudriere(ch, r); pouponniere(ch, r); jardin(ch, r); magasins(ch, r); arene(ch, r); etais(ch, vide)
    zi, xi = np.nonzero(m & (haut == sol) & (d > 2))                            # broussailles sèches
    for k in r.permutation(len(zi))[:260]:
        y = haut[zi[k], xi[k]]
        if ch.V[y, zi[k], xi[k]] and not ch.V[y + 1, zi[k], xi[k]]:
            ch.V[y, zi[k], xi[k]] = ch.b("coarse_dirt"); ch.V[y + 1, zi[k], xi[k]] = ch.b("dead_bush")
    eclaircir(ch, vide)
    return ch, haut, vide


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=7); p.add_argument("--sans-monde", action="store_true")
    a = p.parse_args()
    ch, haut, vide = fabriquer(a.graine)
    np.savez_compressed(ICI.parent / "terrain-termitaille.npz", volume=ch.V, noms=np.array(ch.noms), vide=vide, haut=haut, coin=np.array([-C, 0, -C]))
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["depart"] = {"x": DEPART[0], "y": HAUT + 1, "z": DEPART[1], "yaw": 180}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    print(int((ch.V > 0).sum()), "blocs, sommet", int(haut.max()))
    if not a.sans_monde:
        from monde import ecrire_monde
        ecrire_monde(ch.V, ch.noms, ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", fiche["nom"], (DEPART[0], HAUT + 1, DEPART[1], 180), (-C, 0, -C), biome="termitaille:mine")


if __name__ == "__main__":
    main()
