"""Les outils de dessin du terrain : un grand volume de blocs, du bruit, des courbes."""
import os
import sys
from pathlib import Path

import numpy as np
from scipy import ndimage as ni

ICI = Path(__file__).resolve().parent.parent
sys.path.insert(0, os.environ.get("PORTALRUSH_OUTILS", str(ICI.parent / "outils_ile")))
N, NY, C = 384, 240, 192
pas = lambda x: np.clip(x, 0, 1) ** 2 * (3 - 2 * np.clip(x, 0, 1))


def bruit(forme, echelle, graine, octaves=3):
    r, out, a, t = np.random.default_rng(graine), np.zeros(forme), 1., 0.
    for o in range(octaves):
        e = echelle / 2 ** o
        g = r.standard_normal([int(np.ceil(n / e)) + 4 for n in forme])
        out += a * ni.map_coordinates(g, np.meshgrid(*[np.arange(n) / e + 1 for n in forme], indexing="ij"), order=1 if len(forme) == 3 else 3, mode="nearest")
        t += a * a
        a *= .5
    return out / np.sqrt(t) / .62


class Chantier:
    """Le volume [y, z, x], dans le repère du monde : (0, y, 0) est au milieu de l'île."""

    def __init__(self, graine):
        self.V, self.noms, self.r = np.zeros((NY, N, N), np.uint16), ["air"], np.random.default_rng(graine)
        self.G = np.random.default_rng(graine + 1).standard_normal((40, 64, 64))

    def b(self, nom):
        if nom not in self.noms:
            self.noms.append(nom)
        return self.noms.index(nom)

    def melange(self, y, z, x, blocs, e=3., flou=.6):
        q = ni.map_coordinates(self.G, [np.mod(np.asarray(k) / e, s - 1) for k, s in zip((y, z, x), self.G.shape)], order=1, mode="wrap") / .6 + self.r.normal(0, flou, np.shape(y))
        return np.array([self.b(k) for k in blocs])[np.clip(((q + 1.9) / 3.8 * len(blocs)).astype(int), 0, len(blocs) - 1)]

    def zone(self, x0, x1, y0, y1, z0, z1):
        """(tranches, y, z, x) d'une boîte, bornes comprises."""
        x0, x1, y0, y1, z0, z1 = max(-C, int(np.floor(x0))), min(N - C - 1, int(np.ceil(x1))), max(0, int(y0)), min(NY - 1, int(y1)), max(-C, int(np.floor(z0))), min(N - C - 1, int(np.ceil(z1)))
        return ((slice(y0, y1 + 1), slice(z0 + C, z1 + C + 1), slice(x0 + C, x1 + C + 1)), *np.meshgrid(np.arange(y0, y1 + 1), np.arange(z0, z1 + 1), np.arange(x0, x1 + 1), indexing="ij"))

    def met(self, S, dedans, blocs, y, z, x, vide=False):
        if vide:
            dedans = dedans & (self.V[S] == 0)
        self.V[S][dedans] = self.melange(y[dedans], z[dedans], x[dedans], blocs) if isinstance(blocs, list) else self.b(blocs)

    def boite(self, x0, x1, y0, y1, z0, z1, blocs, vide=False):
        S, y, z, x = self.zone(min(x0, x1), max(x0, x1), y0, y1, min(z0, z1), max(z0, z1))
        self.met(S, np.ones(y.shape, bool), blocs, y, z, x, vide)

    def un(self, x, y, z, b, vide=False):
        i = (int(y), int(z) + C, int(x) + C)
        if all(0 <= k < s for k, s in zip(i, self.V.shape)) and not (vide and self.V[i]):
            self.V[i] = self.b(b)

    def lit(self, x, y, z): return self.noms[self.V[int(y), int(z) + C, int(x) + C]].split("[")[0]

    def fil(self, a, b, bloc, vide=True):
        """Une ligne de blocs de a à b, sans rien écraser."""
        n = int(max(abs(q - p) for p, q in zip(a, b))) + 1
        for t in np.linspace(0, 1, n):
            self.un(*[round(p + t * (q - p)) for p, q in zip(a, b)], bloc, vide)


def le_long(X, Z, P):
    """Distance à une ligne brisée, hauteur de la ligne au point le plus proche, et chemin parcouru jusque-là."""
    D, H, L, s = np.full(X.shape, 999.), np.zeros(X.shape), np.zeros(X.shape), 0.
    for (a, b, h), (c, e, k) in zip(P[:-1], P[1:]):
        n = np.hypot(c - a, e - b)
        t = np.clip(((X - a) * (c - a) + (Z - b) * (e - b)) / n ** 2, 0, 1)
        d = np.hypot(X - a - t * (c - a), Z - b - t * (e - b))
        q = d < D
        D[q], H[q], L[q] = d[q], (h + t * (k - h))[q], (s + t * n)[q]
        s += n
    return D, H, L
