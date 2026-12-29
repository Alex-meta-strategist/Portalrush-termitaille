# Le chef dort tant que personne n'entre dans sa tente.
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=termitaille.habitant,tag=gardes.chef,scores={moteur.dort=1,moteur.mort=0}] positioned -11.5 65 -121.5 if entity @a[tag=moteur.proie,distance=..26] at @s run function gardes:sommeil/reveiller
