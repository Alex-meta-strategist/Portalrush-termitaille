# Mèchecourte. Action « crochet », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^1.6 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:2.8,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 0.9 0.8
