# Termitaille, une journée normale à la mine

![Termitaille, une journée normale à la mine](images/termitaille-en-jeu.png)

Une île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Des pirates exploitent une mine, et tombent sur la colonie de termites qui gère les lieux. On traverse le camp, la poudrière, la pouponnière, le jardin et les magasins, jusqu'à l'arène de Pangolosse.

## Installer

Sur le serveur Portalrush, l'île se rejoint par son portail. Pour l'essayer seule :

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les quatre du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/termitaille-textures` et le pack `portalrush-affinites-textures` du socle dans ton dossier `resourcepacks`, puis active-les dans Options > Packs de ressources.
4. Ouvre le monde.

Fait pour Minecraft Horizon, version 26.4.1.

## Les monstres

| Monstre | Points de vie | Rôle |
|---|---|---|
| Piochon | 66 | Petit termite mineur |
| Mèchecourte | 74 | Pirate, lance de la TNT |
| Enclumouche | 80 | Vole, puis se laisse tomber sur toi |
| Pangolosse | 1000 | Le chef : se met en boule, charge et rebondit. Après plusieurs rebonds il finit sur le dos, c'est le moment de frapper |

## Les armes

| Arme | Dégâts |
|---|---|
| Pioche de Piochon | 4,7 |
| Crochet de Mèchecourte | 5 |
| Enclume volante | 9,3 |
| Écaille de Pangolosse | 5,4 |

L'armure de l'île est l'**Armure d'Ouvrière**, d'affinité Sculk.

Le portail de retour s'ouvre là où vivait Pangolosse.

## En images

![Les créatures](images/creatures-termitaille.png)

![Le terrain](images/terrain-termitaille.png)

## Changer quelque chose

| Pour changer | Va dans |
|---|---|
| La place d'un monstre ou d'un coffre, le départ, le chef | `ile.json` |
| La vie, les dégâts, les attaques d'un monstre | `monstres.json` |
| Les chiffres d'une arme, d'une armure | `armes.json`, `armures.json` |
| Un modèle | `blockbench/` (les recettes qui les dessinent sont dans `blockbench/recettes/`) |
| Le contenu d'un coffre | `datapacks/termitaille-butin/data/termitaille/loot_table/coffres/` |
| Un livre | `datapacks/termitaille-histoire/data/termitaille/loot_table/livres/` |
| Le relief | `terrain/` |

`fabrique/tout.sh` refait l'île avec le socle et les outils d'`outils/atelier` du dépôt [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Le butin est ensuite épuré par `serveur/equilibre/equilibre.py` : à relancer après une nouvelle fabrication.

Essayée en jeu avec un robot aidé. Pas encore essayée à plusieurs, ni Pangolosse battu sans aide.
