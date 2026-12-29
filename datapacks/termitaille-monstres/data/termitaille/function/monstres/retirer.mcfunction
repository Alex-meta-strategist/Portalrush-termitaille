# Efface tous les monstres qui ne gardent pas une île (ceux des œufs, par exemple).
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=!gardes.poste] at @s run function moteur:monstre/effacer
bossbar set termitaille:monstres/pangolosse players
