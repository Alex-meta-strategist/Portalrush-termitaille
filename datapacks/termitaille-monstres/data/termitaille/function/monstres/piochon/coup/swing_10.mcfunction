# Piochon. Action « swing », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.2 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:1.9,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 0.7 1.4
