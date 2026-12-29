"""Écrit un monde vide de tout sauf ton île, des structures, et les fonctions qui les posent.

    from monde import ecrire_monde, ecrire_structure, ecrire_montage

Un volume est un tableau numpy d'indices [y, z, x], avec la liste des noms de blocs : 0 = "air",
puis "stone", "oak_log[axis=y]"... Les fichiers de base (règles, horloge, génération du vide) viennent d'un
monde modèle : Portalrush-pierrame/monde convient, il ne contient ni joueur ni datapack.
"""
import re
import shutil
import struct
import time
import zlib
from pathlib import Path

import numpy as np

import nbt
from nbt import B, BA, F, I, IA, L, LA


def bloc(nom):
    """« oak_log[axis=y] » -> bloc avec ses propriétés"""
    m = re.fullmatch(r"([a-z0-9_:]+)(?:\[(.*)\])?", nom)
    n = m[1] if ":" in m[1] else "minecraft:" + m[1]
    return n, dict(p.split("=") for p in m[2].split(",")) if m[2] else {}


def lumiere_du_ciel(plein, trouble=None):
    """Niveau 0 à 15 par bloc : vertical sans perte, puis un niveau de moins par bloc parcouru."""
    ouvert = ~np.maximum.accumulate((plein if trouble is None else plein | trouble)[::-1], 0)[::-1]
    lum, frontiere = np.where(ouvert, 15, 0).astype(np.uint8), ouvert
    libre = ~plein & ~ouvert
    for niveau in range(14, 0, -1):
        v = np.zeros_like(plein)
        for axe in range(3):
            a, b = [slice(None)] * 3, [slice(None)] * 3
            a[axe], b[axe] = slice(1, None), slice(None, -1)
            v[tuple(a)] |= frontiere[tuple(b)]
            v[tuple(b)] |= frontiere[tuple(a)]
        frontiere = v & libre
        if not frontiere.any():
            break
        lum[frontiere] = niveau
        libre &= ~frontiere
    return lum


def tasser(vals, bits):
    par = 64 // bits
    n = (len(vals) + par - 1) // par
    v = np.zeros(n * par, np.uint64)
    v[:len(vals)] = vals
    v, o = v.reshape(n, par), np.zeros(n, np.uint64)
    for k in range(par):
        o |= v[:, k] << np.uint64(bits * k)
    return LA(o.astype(np.int64).tolist())




PLEINS = ("shroomlight", "sea_lantern", "glowstone", "froglight", "bedrock", "grass_block")


# ce qui laisse passer la lumière, et ce qui en donne (premier nom trouvé)
TRANSPARENT = ("light[", "glass", "carpet", "slab", "stairs", "wall", "chain", "lantern", "fence", "water", "leaves", "candle", "skull", "cake", "bars", "rod", "pot[", "cobweb", "eyeblossom", "short_", "dead_bush", "wither_rose", "banner", "cauldron", "campfire", "cluster", "roots", "bed[", "grass[")
LUEUR = {**{f"light[level={n}": n for n in range(15, 0, -1)}, "shroomlight": 15, "soul_lantern": 10, "lantern": 15, **{f"candles={n},lit=true": 3 * n for n in (4, 3, 2, 1)}, "smoker": 13, "crying_obsidian": 10, "froglight": 15, "soul_campfire": 10, "campfire": 15, "amethyst_cluster": 5, "glowstone": 15}


def lumiere_des_blocs(W, noms, plein):
    """Lumière des blocs qui brillent, 0 à 15 : un niveau de moins par bloc parcouru."""
    force = np.array([next((v for k, v in LUEUR.items() if k in n), 0) for n in noms], np.uint8)
    lum = force[W]
    for niveau in range(14, 0, -1):
        f, v = lum == niveau + 1, np.zeros_like(plein)
        if not f.any():
            continue
        for axe in range(3):
            a, b = [slice(None)] * 3, [slice(None)] * 3
            a[axe], b[axe] = slice(1, None), slice(None, -1)
            v[tuple(a)] |= f[tuple(b)]
            v[tuple(b)] |= f[tuple(a)]
        lum[v & ~plein & (lum < niveau)] = niveau
    return lum


def tasser(vals, bits):
    par = 64 // bits
    n = (len(vals) + par - 1) // par
    v = np.zeros(n * par, np.uint64)
    v[:len(vals)] = vals
    v, o = v.reshape(n, par), np.zeros(n, np.uint64)
    for k in range(par):
        o |= v[:, k] << np.uint64(bits * k)
    return LA(o.astype(np.int64).tolist())


def ecrire_monde(volume, noms, modele, sortie, nom, depart, coin, biome="minecraft:plains", graine=0):
    """volume [y, z, x] ; coin = (x, y, z) du premier bloc dans le monde ; depart = (x, y, z, yaw)."""
    modele, sortie = Path(modele), Path(sortie)
    if sortie.exists():
        raise SystemExit(f"{sortie} existe déjà : choisis un autre nom, je n'écrase pas un monde")
    (sortie / "data/minecraft").mkdir(parents=True)
    regions = sortie / "dimensions/minecraft/overworld/region"
    regions.mkdir(parents=True)
    niveau = nbt.loads((modele / "level.dat").read_bytes())
    donnees = niveau["Data"]["DataVersion"] if "DataVersion" in niveau["Data"] else niveau["DataVersion"]
    ny, nz, nx = volume.shape
    x0, y0, z0 = coin
    if y0 < -64 or y0 + ny > 320:
        raise SystemExit(f"L'île va de y={y0} à y={y0 + ny} : le jeu accepte de -64 à 320")
    # grille alignée sur les tronçons, avec un tronçon vide autour
    cx0, cz0, cx1, cz1 = (x0 >> 4) - 1, (z0 >> 4) - 1, ((x0 + nx - 1) >> 4) + 1, ((z0 + nz - 1) >> 4) + 1
    W = np.zeros((384, (cz1 - cz0 + 1) * 16, (cx1 - cx0 + 1) * 16), np.uint16)
    W[y0 + 64:y0 + 64 + ny, z0 - cz0 * 16:z0 - cz0 * 16 + nz, x0 - cx0 * 16:x0 - cx0 * 16 + nx] = volume
    opaque = ~np.array([n in ("air", "brown_mushroom", "red_mushroom") or "rail[" in n or not n.startswith(PLEINS) and "_froglight" not in n and any(t in n for t in TRANSPARENT) for n in noms])[W]
    trouble = np.array([n.startswith("pale_oak_leaves") for n in noms])[W]        # laisse passer la lumière, mais en l'affaiblissant
    ciel, feu, blocs, paquets = lumiere_du_ciel(opaque, trouble), lumiere_des_blocs(W, noms, opaque), [bloc(n) for n in noms], {}

    def entree(i):
        n, p = blocs[i]
        return {"id": n, "properties": p} if p else n
    for cz in range(cz0, cz1 + 1):
        for cx in range(cx0, cx1 + 1):
            a, b = (cz - cz0) * 16, (cx - cx0) * 16
            C, SK, FE = W[:, a:a + 16, b:b + 16], ciel[:, a:a + 16, b:b + 16], feu[:, a:a + 16, b:b + 16]
            h = 384 - np.argmax(C[::-1] > 0, 0)
            h[~(C > 0).any(0)] = 0
            haut, sections = int(h.max() - 1) // 16 if h.max() else -1, []
            for s in range(24):
                u, inv = np.unique(C[s * 16:s * 16 + 16], return_inverse=True)
                e = [entree(i) for i in u]
                if any(isinstance(q, dict) for q in e):     # liste mélangée : le jeu emballe les noms seuls dans {"": nom}
                    e = [q if isinstance(q, dict) else {"": q} for q in e]
                etats = {"palette": e}
                if len(u) > 1:
                    etats["data"] = tasser(inv.ravel().astype(np.uint64), max(4, (len(u) - 1).bit_length()))
                sec = {}
                if haut >= 0 and s <= haut + 1:
                    l = SK[s * 16:s * 16 + 16].ravel()
                    sec["SkyLight"] = BA((l[0::2] | (l[1::2] << 4)).astype(np.int8).tolist())
                l = FE[s * 16:s * 16 + 16].ravel()
                if l.any():                                 # sans elle, le jeu croit la lumière déjà calculée et tout reste noir
                    sec["BlockLight"] = BA((l[0::2] | (l[1::2] << 4)).astype(np.int8).tolist())
                sec.update(Y=B(s - 4), biomes={"palette": [biome]}, block_states=etats)
                sections.append(sec)
            hp = tasser(h.ravel().astype(np.uint64), 9)
            t = {"DataVersion": I(donnees), "Heightmaps": {k: hp for k in ("MOTION_BLOCKING", "MOTION_BLOCKING_NO_LEAVES", "OCEAN_FLOOR", "WORLD_SURFACE")}, "InhabitedTime": L(0), "LastUpdate": L(0),
                 "PostProcessing": [[] for _ in range(24)], "block_entities": [], "block_ticks": [], "fluid_ticks": [], "isLightOn": B(1), "sections": sections, "status": "minecraft:full",
                 "structures": {"References": {}, "starts": {}}, "xPos": I(cx), "yPos": I(-4), "zPos": I(cz)}
            paquets.setdefault((cx >> 5, cz >> 5), {})[(cx & 31) + (cz & 31) * 32] = zlib.compress(nbt.dumps(t, False), 6)
    for (rx, rz), cs in paquets.items():
        loc, ts, corps, sec = bytearray(4096), bytearray(4096), b"", 2
        for i, d in sorted(cs.items()):
            p = struct.pack(">IB", len(d) + 1, 2) + d
            n = (len(p) + 4095) // 4096
            struct.pack_into(">I", loc, 4 * i, (sec << 8) | n)
            struct.pack_into(">I", ts, 4 * i, int(time.time()))
            corps += p + b"\0" * (n * 4096 - len(p))
            sec += n
        (regions / f"r.{rx}.{rz}.mca").write_bytes(bytes(loc) + bytes(ts) + corps)
    for f in (modele / "data/minecraft").glob("*.dat"):
        if f.name in ("game_rules.dat", "weather.dat", "world_clocks.dat", "world_gen_settings.dat"):
            shutil.copy(f, sortie / "data/minecraft" / f.name)
    g = nbt.loads((sortie / "data/minecraft/world_gen_settings.dat").read_bytes())
    g["data"]["seed"] = L(graine)
    (sortie / "data/minecraft/world_gen_settings.dat").write_bytes(nbt.dumps(g))
    D = niveau["Data"]
    D["LevelName"], D["LastPlayed"], D["Time"] = nom, L(0), L(0)
    D["spawn"]["pos"], D["spawn"]["yaw"] = IA([int(v) for v in depart[:3]]), F(depart[3])
    for cle in ("Player", "singleplayer_uuid"):             # jamais de trace d'un joueur dans un monde partagé
        D.pop(cle, None)
    D["DataPacks"] = {"Enabled": ["vanilla"], "Disabled": []}
    (sortie / "level.dat").write_bytes(nbt.dumps(niveau))
    return paquets


def ecrire_structure(volume, noms, chemin, data_version, entites=()):
    """Un bâtiment. L'indice 65535 veut dire « ne pas toucher » ; 0 (air) creuse. entites = {(x, y, z): données du coffre...}"""
    ny, nz, nx = volume.shape
    if max(nx, nz) > 50:                                    # plus large n'a jamais été essayé dans Horizon
        raise SystemExit(f"{chemin} : coupe ce bâtiment en morceaux de 50 blocs de large au plus")
    u, inv = np.unique(volume, return_inverse=True)
    inv, palette, rang, blocs, entites = inv.reshape(volume.shape), [], {}, [], dict(entites)
    for k, i in enumerate(u):
        if i != 65535:
            n, p = bloc(noms[i])
            rang[k] = len(palette)
            palette.append({"Name": n, **({"Properties": p} if p else {})})
    for y, z, x in np.argwhere(volume != 65535):
        b = {"pos": [I(x), I(y), I(z)], "state": I(rang[inv[y, z, x]])}
        if (x, y, z) in entites:
            b["nbt"] = entites[(x, y, z)]
        blocs.append(b)
    chemin = Path(chemin)
    chemin.parent.mkdir(parents=True, exist_ok=True)
    chemin.write_bytes(nbt.dumps({"DataVersion": I(data_version), "size": [I(nx), I(ny), I(nz)], "palette": palette, "blocks": blocs, "entities": []}))


def ecrire_montage(ile, batiments, dossier):
    """Écrit terrain/tentes/*.mcfunction et terrain/installer.mcfunction.

    batiments = [{"id": "hutte", "nom": "La Hutte", "pieces": [("hutte", x, y, z, largeur, profondeur)]}]
    Chaque bâtiment attend que son terrain soit chargé, se pose, puis appelle le suivant : tout poser d'un coup fige le jeu.
    """
    base = Path(dossier) / f"datapacks/{ile}-terrain/data/{ile}/function/terrain"
    for i, b in enumerate(batiments):
        P = b["pieces"]
        x0, z0 = min(p[1] for p in P), min(p[3] for p in P)
        x1, z1 = max(p[1] + p[4] for p in P), max(p[3] + p[5] for p in P)
        moi = f"{ile}:terrain/tentes/{b['id']}"
        L_ = [f"# {b['nom']}. Attend que le terrain soit chargé, se pose, puis passe au suivant.", f"forceload add {x0} {z0} {x1} {z1}"]
        L_ += [f"execute unless loaded {x} 100 {z} run return run schedule function {moi} 10t replace" for x in (x0, (x0 + x1) // 2, x1) for z in (z0, (z0 + z1) // 2, z1)]
        L_ += [f"place template {ile}:{p[0]} {p[1]} {p[2]} {p[3]}" for p in P]
        L_ += [f"kill @e[type=minecraft:item,x={x0},y=-64,z={z0},dx={x1 - x0},dy=384,dz={z1 - z0}]", f"forceload remove {x0} {z0} {x1} {z1}",
               f"function {ile}:terrain/tentes/{batiments[i + 1]['id']}" if i + 1 < len(batiments) else f"function {ile}:terrain/termine"]
        (base / "tentes").mkdir(parents=True, exist_ok=True)
        (base / f"tentes/{b['id']}.mcfunction").write_text("\n".join(L_) + "\n", "utf8", newline="\n")
    f = base / "installer.mcfunction"
    L_ = [l for l in f.read_text("utf8").strip().split("\n") if not l.startswith("function ")]
    f.write_text("\n".join(L_ + [f"function {ile}:terrain/" + (f"tentes/{batiments[0]['id']}" if batiments else "termine")]) + "\n", "utf8", newline="\n")
