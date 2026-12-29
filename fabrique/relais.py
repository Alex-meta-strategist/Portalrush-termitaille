"""Après fabriquer_monstres.py : en groupe les monstres se relaient (même règle que Portalrush/equilibre). Ajoute la marque equilibre.json."""
from base import *
rep="execute if score #p3 moteur.var matches 0 run return 0\n"
for m in ("piochon","mechecourte","enclumouche"):
    f=R/f"datapacks/termitaille-monstres/data/termitaille/function/monstres/{m}/attaquer.mcfunction"; t=f.read_text("utf8")
    if "#encours" in t: continue
    assert t.count(rep)==1
    f.write_text(t.replace(rep,rep+"# en groupe, ils se relaient : au plus une attaque en cours, plus une par joueur proche\n"
     "scoreboard players set #encours moteur.var -1\n"
     "execute on vehicle at @s as @a[tag=moteur.proie,distance=..12] run scoreboard players remove #encours moteur.var 1\n"
     "execute on vehicle at @s as @e[type=minecraft:item_display,tag=moteur.racine,scores={moteur.action=1,moteur.mort=0},distance=..10] run scoreboard players add #encours moteur.var 1\n"
     "execute if score #encours moteur.var matches 0.. run return 0\n"),"utf8",newline="\n")
J("equilibre.json",{"version":1})
