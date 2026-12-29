"""Couleurs communes de la termitière."""
import sys
from pathlib import Path
from dessiner_monstres import Monstre, dessin, doux, elan, arret, droit, sin, cos
SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
def matieres(M):
    M.matiere("chitine", [(126, 66, 28), (160, 88, 36), (192, 112, 46), (218, 142, 66), (238, 174, 98)], "cuir")
    M.matiere("chitine_pale", [(186, 146, 96), (208, 170, 116), (228, 194, 142), (244, 218, 174)], "cuir")
    M.matiere("chitine_noire", [(52, 30, 24), (72, 42, 30), (96, 56, 38), (122, 74, 48)], "cuir")
    M.matiere("terre", [(118, 74, 50), (140, 92, 62), (162, 110, 76), (182, 130, 92)], "roche")
    M.matiere("aile", [(170, 190, 196), (196, 214, 216), (220, 234, 232), (240, 248, 244)], "peau")
    M.matiere("acier", [(84, 88, 96), (112, 118, 126), (146, 152, 160), (184, 190, 196)], "cuir")
    M.matiere("lampe", [(236, 150, 40), (252, 190, 70), (255, 222, 120), (255, 246, 196)], "lueur")

def cles_libres(M, nom, duree, cles, jusqua=99, **k):
    """Comme par_cles, mais les pattes quittent le sol jusqu'a la seconde donnee."""
    vrai, lib = M.animation, {"pied_" + J["nom"]: None for J in M.jambes}
    M.animation = lambda n, d, f, b=False, t=False: vrai(n, d, lambda s: {**f(s), **(lib if s < jusqua else {})}, b, t)
    M.par_cles(nom, duree, cles, **k); del M.animation
