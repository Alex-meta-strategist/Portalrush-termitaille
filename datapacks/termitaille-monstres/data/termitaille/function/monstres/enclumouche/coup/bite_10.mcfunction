# Enclumouche. Action « bite », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^1.8 as @e[type=#moteur:cibles,distance=..1.6] run function moteur:frapper {degats:2.4,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 0.9 0.7
