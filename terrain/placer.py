"""Pose les monstres et les coffres de Termitaille, là où l'on peut vraiment aller à pied, et remplit ile.json.

    python placer.py        (après fabriquer_ile.py, avant generer_ile.py)
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

from fabriquer_ile import ARENE, C, DEPART, GALERIES, HAUT, JARDIN, MAGASINS, POUDRIERE, POUPONNIERE

ICI = Path(__file__).resolve().parent.parent
MOUS = ("air", "light", "short_grass", "pale_moss_carpet", "hanging_roots", "cobweb", "rail", "brown_mushroom", "red_mushroom", "dead_bush", "white_carpet", "orange_carpet", "brown_carpet")
SENS = (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1))


def marcher(S, depart):
    N = S.shape[1]
    vu, q = {depart}, deque([depart])
    while q:
        x, z, y = q.popleft()
        for _, a, b in SENS:
            u, w = x + a, z + b
            if not (0 <= u < N and 0 <= w < N):
                continue
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                if v > y and S[y + 2, z, x]:
                    continue
                if S[v - 1, w, u] and not S[v:max(v, y) + 2, w, u].any():
                    if (u, w, v) not in vu:
                        vu.add((u, w, v))
                        q.append((u, w, v))
                    break
    return vu


def main():
    T = np.load(ICI.parent / "terrain-termitaille.npz")
    V, noms = T["volume"], [str(n) for n in T["noms"]]
    S = ~np.isin(V, [i for i, b in enumerate(noms) if b.split("[")[0] in MOUS])
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    d = (DEPART[0] + C, DEPART[1] + C, HAUT + 1)
    vu = marcher(S, d)
    etages = {}
    for x, z, y in vu:
        etages.setdefault((x, z), []).append(y)
    pris, postes, coffres = [], [], []

    def niveau(u, w, y0, tolere):
        return next((y for y in etages.get((u, w), ()) if y0 is None or abs(y - y0) <= tolere), None)

    def poste(m, x, z, regarde, y0, r=1, haut=3, ecart=3.5, loin=8, tolere=2):
        for _, u, w in sorted((a * a + b * b, int(x + C) + a, int(z + C) + b) for a in range(-loin, loin + 1) for b in range(-loin, loin + 1)):
            y = niveau(u, w, y0, tolere)
            if y is None or any(np.hypot(u - a, w - b) < max(ecart, e) and abs(y - v) < 6 for a, b, v, e in pris):
                continue
            if S[y + 1:y + haut, w - r:w + r + 1, u - r:u + r + 1].any() or any(niveau(u + a, w + b, y, 1) is None for a in range(-r, r + 1) for b in range(-r, r + 1)):
                continue
            pris.append((u, w, y, ecart))
            yaw = (round(np.degrees(np.arctan2(-(regarde[0] - u + C), regarde[1] - w + C)) / 5) * 5 + 180) % 360 - 180
            postes.append({"monstre": m, "x": u - C + .5, "y": int(y), "z": w - C + .5, "yaw": int(yaw)})
            return
        raise SystemExit(f"Pas de place pour {m} près de {x}, {z}")

    def coffre(contenu, x, z, y0, loin=11, tolere=1):
        choix = []
        for a in range(-loin, loin + 1):
            for b in range(-loin, loin + 1):
                u, w = int(x + C) + a, int(z + C) + b
                y = niveau(u, w, y0, tolere)
                if y is None or V[y, w, u] and noms[V[y, w, u]].split("[")[0] != "light" or S[y + 1, w, u] or any(np.hypot(u - i, w - j) < 2 and abs(y - v) < 4 for i, j, v, e in pris):
                    continue
                for sens, dx, dz in SENS:
                    if S[y, w - dz, u - dx] and niveau(u + dx, w + dz, y, 0) and niveau(u + 2 * dx, w + 2 * dz, y, 1):
                        choix.append((a * a + b * b, u, y, w, sens))
        if not choix:
            raise SystemExit(f"Pas de mur pour un coffre près de {x}, {z}")
        _, u, y, w, sens = min(choix)
        pris.append((u, w, y, 0))
        coffres.append({"x": u - C, "y": int(y), "z": w - C, "sens": sens, "contenu": contenu})

    M, P, E = "mechecourte", "piochon", "enclumouche"
    s = HAUT + 1
    # --- le chef au milieu de l'arène, et cinq termites qui n'ont pas eu le temps de partir
    a, b, h, r, _ = ARENE
    poste("pangolosse", a, b, (a + 10, b + 20), h + 1, 2, 5, 9)
    for k in (20, 110, 160, 230, 320):
        poste(P, a + 21 * np.cos(np.radians(k)), b + 21 * np.sin(np.radians(k)), (a, b), h + 1, ecart=5)
    # --- le camp : une journée normale
    for x, z in ((-6, 112), (12, 106), (-16, 96), (8, 88), (-8, 84)):
        poste(M, x, z, (0, 134), s, ecart=6)
    for x, z in ((-20, 112), (18, 92)):
        poste(E, x, z, (0, 120), s, 1, 7, 6)
    # --- la poudrière
    a, b, h, r, _ = POUDRIERE
    for dx, dz in ((-6, -2), (4, -5), (1, 6)): poste(M, a + dx, b + dz, (a + 8, b + 9), h + 1, ecart=4)
    for dx, dz in ((-3, 2), (6, 1)): poste(P, a + dx, b + dz, (a + 8, b + 9), h + 1, ecart=3)
    # --- la pouponnière : ne pas réveiller
    a, b, h, r, _ = POUPONNIERE
    for dx, dz in ((-8, 4), (-6, 7), (7, -4), (9, -2), (2, -9), (-2, -8)): poste(P, a + dx, b + dz, (a - r, b), h + 1, ecart=2.6)
    for dx, dz in ((9, 8), (-9, -6)): poste(E, a + dx, b + dz, (a - r, b), h + 1, 1, 6, 5)
    # --- le jardin de champignons
    a, b, h, r, _ = JARDIN
    for dx, dz in ((-5, 4), (-7, 6), (6, 2), (8, 0), (-4, -10), (3, -14)): poste(P, a + dx, b + dz, (a + 8, b + r), h + 1, ecart=2.6)
    for dx, dz in ((-10, -1), (7, 11), (4, -8)): poste(E, a + dx, b + dz, (a + 8, b + r), h + 1, 1, 5, 5)
    # --- les magasins : ceux qui ont signé le contrat
    a, b, h, r, _ = MAGASINS
    for dx, dz in ((-6, 5), (6, -4), (3, 8)): poste(M, a + dx, b + dz, (a - r, b), h + 1, ecart=4)
    for dx, dz in ((-8, -5), (-6, -7), (7, 3), (0, -9)): poste(P, a + dx, b + dz, (a - r, b), h + 1, ecart=2.6)
    poste(E, a - 9, b + 1, (a - r, b), h + 1, 1, 6, 5)
    # --- les galeries : une rencontre au milieu de chacune
    for nom, qui in (("etais", (P, P, M)), ("couvain", (P, P, E)), ("champignons", (P, P, P)), ("derniere", (E, P, P, M))):
        Q = GALERIES[nom][0]
        for k, m in enumerate(qui):
            u = (k + 1.5) / (len(qui) + 1.5) * (len(Q) - 1); i = min(int(u), len(Q) - 2); f = u - i
            x, z, y = (Q[i][c] * (1 - f) + Q[i + 1][c] * f for c in range(3))
            poste(m, x + (-1.5, 1.5)[k % 2], z, Q[0], round(y) + 1, 1 if m == E else 0, 4, 2.4, 6, 3)
    # --- les coffres
    coffre("camp", 18, 103, s, 8); coffre("camp", -24, 87, s, 8); coffre("camp", -12, 80, s)
    a, b, h, r, _ = POUDRIERE
    coffre("poudriere", a - 12, b + 2, h + 1); coffre("poudriere", a + 6, b - 11, h + 1)
    a, b, h, r, _ = POUPONNIERE
    coffre("colonie", a + 14, b, h + 1); coffre("colonie", a - 2, b + 14, h + 1); coffre("colonie", a - 2, b - 14, h + 1)
    a, b, h, r, _ = JARDIN
    coffre("colonie", a - 18, b + 5, h + 1); coffre("colonie", a - 8, b - 18, h + 1); coffre("colonie", a + 18, b + 3, h + 1)
    a, b, h, r, _ = MAGASINS
    coffre("magasins", a + 13, b + 2, h + 1); coffre("magasins", a - 4, b - 13, h + 1); coffre("magasins", a + 2, b + 13, h + 1)
    a, b, h, r, _ = ARENE
    for k in (250, 290): coffre("pangolosse", a + (r + 1) * np.cos(np.radians(k)), b + (r + 1) * np.sin(np.radians(k)), h + 1, 5)

    fiche["chef"] = {"monstre": "pangolosse", "nom": "Pangolosse", "reveil": "Il a vu les murs. Puis il t'a vu", "victoire": "La colonie te propose un contrat",
                     "zone": {"x": ARENE[0] + .5, "y": ARENE[2] + 1, "z": ARENE[1] + .5, "rayon": ARENE[3] - 1}}
    lieux = (("Le camp", (0, 100, HAUT, 30)), ("La poudrière", POUDRIERE), ("La pouponnière", POUPONNIERE), ("Le jardin", JARDIN), ("Les magasins", MAGASINS), ("L'arène", ARENE))
    fiche["tentes"] = [{"nom": n, "x": q[0], "y": q[2] + 1, "z": q[1], "rayon": q[3]} for n, q in lieux]
    fiche["postes"], fiche["coffres"] = postes, coffres
    t = json.dumps({k: v for k, v in fiche.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
    ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in fiche[k]) + "\n  ]"
    (ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
    compte = {}
    for p in postes:
        compte[p["monstre"]] = compte.get(p["monstre"], 0) + 1
    print(compte, len(postes), "monstres,", len(coffres), "coffres")
    prof = parcours(vu, d)
    for n, q in lieux:
        print(f"  {n} :", min((prof[(q[0] + C + a, q[1] + C + b, y)] for a in range(-6, 7) for b in range(-6, 7) for y in etages.get((q[0] + C + a, q[1] + C + b), ()) if abs(y - q[2] - 1) < 3), default="PAS ACCESSIBLE"), "pas depuis le départ")
    print("cases atteintes sur le toit de la termitière :", sum(z - C < 60 and y > HAUT + 14 for x, z, y in vu))


def parcours(vu, d):
    prof, q = {d: 0}, deque([d])
    while q:
        x, z, y = c = q.popleft()
        for _, a, b in SENS:
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                n = (x + a, z + b, v)
                if n in vu:
                    if n not in prof:
                        prof[n] = prof[c] + 1; q.append(n)
                    break
    return prof


if __name__ == "__main__":
    main()
