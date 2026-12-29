"""Les quatre armes de Termitaille.   python armes.py   puis   fabriquer_armes.py"""
import os
import sys
from pathlib import Path

ICI = Path(__file__).resolve().parent
sys.path.insert(0, os.environ.get("PORTALRUSH_OUTILS", str(ICI.parents[2] / "outils_ile")))
import dessiner_armes as D                                                      # noqa: E402
from dessiner_armes import Arme, motif                                          # noqa: E402

ARMES = ICI.parent / "armes"
ARMES.mkdir(parents=True, exist_ok=True)
D.MATIERES.update({k: D.T(*v) for k, v in {
    "ecaille": ((140, 82, 30), (184, 116, 46), (220, 154, 72), (242, 190, 108), (255, 222, 156)), "ambre": ((196, 108, 20), (236, 150, 36), (255, 190, 72), (255, 220, 130), (255, 242, 196)),
    "chair": ((168, 120, 92), (200, 152, 118), (226, 184, 148), (242, 210, 178)), "turquoise": ((18, 104, 110), (30, 150, 156), (54, 196, 200), (120, 232, 232), (200, 250, 248)),
    "bleu": ((40, 58, 84), (58, 82, 114), (82, 110, 146), (112, 142, 176)), "acier": ((74, 78, 90), (104, 108, 122), (140, 145, 158), (180, 185, 196), (222, 226, 232))}.items()})
brille = dict(lumiere=15)

# ---- Pioche de Piochon : une mandibule emmanchée
A = Arme("pioche_piochon", graine=3)
A.centre("bout", 8, -10, -8.4, 2.6, 2.6, "ambre")
A.centre("manche", 8, -8.4, 13, 1.9, 1.9, "bois")
A.centre("lien", 8, 9.4, 11, 2.6, 2.6, "cuir")
A.centre("tete", 8, 11.4, 14.6, 4, 3.2, "chair")
for s, n in ((-1, "a"), (1, "b")):
    p = A.segment(f"mandibule_{n}", (8 + 1.4 * s, 13.2), 90 * -s, 5, 2.4, 2, "chair")
    A.segment(f"pointe_{n}", (8 + 5.8 * s, 13.2), 112.5 * -s, 4, 1.4, 1.4, "turquoise", **brille)
A.enregistrer(ARMES / "pioche_piochon.bbmodel", poignee=-1, echelle=.56, angle=-12)

# ---- Crochet de Mèchecourte : la main de rechange, avec une mèche au pommeau
A = Arme("crochet_mecheur", graine=5)
A.centre("meche", 8, -10, -7.6, 1, 1, "braise", **brille)
A.centre("pommeau", 8, -7.8, -5, 3.4, 3.4, "rouge")
A.centre("poignee", 8, -5, 3, 2, 2, "cuir")
A.cube("garde", (4.4, 3, 5.6), (11.6, 4.6, 10.4), "or", sens="x")
p = A.segment("tige", (8, 4.6), 0, 7, 2, 1.8, "acier")
p = A.segment("courbe_1", p, 45, 4, 1.8, 1.6, "acier")
p = A.segment("courbe_2", p, 90, 4, 1.6, 1.5, "acier")
p = A.segment("courbe_3", p, 135, 4, 1.4, 1.3, "acier")
A.segment("pointe", p, 157.5, 2.6, .8, .8, "fil")
A.enregistrer(ARMES / "crochet_mecheur.bbmodel", poignee=-1, echelle=.6, angle=-10)

# ---- Enclume volante : le ventre d'une Enclumouche, avec ses ailes
A = Arme("enclume_volante", graine=7)
A.centre("manche", 8, -13, 13, 2.3, 2.3, "bois_noir")
A.centre("prise", 8, -6, 2, 2.8, 2.8, "cuir")
A.centre("socle", 8, 11.4, 13.4, 6.4, 6, "bleu")
A.centre("taille", 8, 13.4, 15.4, 4.6, 4.4, "bleu")
A.centre("enclume", 8, 15.4, 20, 10, 6.4, "acier")
A.cube("corne", (.4, 16.4, 6.4), (3, 19.2, 9.6), "acier")
A.cube("oeil_a", (4.6, 16.8, 4.4), (6.6, 18.8, 4.9), "turquoise", **brille)
A.cube("oeil_b", (9.4, 16.8, 4.4), (11.4, 18.8, 4.9), "turquoise", **brille)
A.cube("aile_a", (7.6, 20, 9), (8.4, 24, 14), "ambre")
A.cube("aile_b", (7.6, 20, 2), (8.4, 24, 7), "ambre")
A.enregistrer(ARMES / "enclume_volante.bbmodel", poignee=0, echelle=.48, angle=-12)

# ---- Écaille de Pangolosse : une lame d'écailles qui se chevauchent
A = Arme("ecaille_pangolosse", graine=11)
A.centre("pommeau", 8, -12, -8.6, 3.8, 3.8, "ecaille")
A.centre("poignee", 8, -8.6, 2, 2.3, 2.3, "cuir")
A.centre("garde", 8, 2, 4.6, 7.6, 3.6, "ecaille")
A.cube("joyau", (7, 2.3, 5.6), (9, 4.3, 10.4), "turquoise", **brille)
for i in range(5):
    y, w = 4.6 + 4.6 * i, 5 - .55 * i
    A.centre(f"ecaille_{i}", 8, y, y + 5, w, 1.8 - .12 * i, "ecaille")
    A.segment(f"pointe_a{i}", (8 - w / 2 + .5, y + 2.6), 22.5, 3, 1.3, 1, "ambre")
    A.segment(f"pointe_b{i}", (8 + w / 2 - .5, y + 2.6), -22.5, 3, 1.3, 1, "ambre")
A.centre("pointe", 8, 27.4, 31, 1.4, 1, "ambre")
A.enregistrer(ARMES / "ecaille_pangolosse.bbmodel", poignee=-1, echelle=.52, angle=-12)
