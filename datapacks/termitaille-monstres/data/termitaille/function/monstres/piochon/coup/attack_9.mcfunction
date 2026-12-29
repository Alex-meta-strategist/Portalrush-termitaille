# Piochon. Action « attack », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.3 as @e[type=#moteur:cibles,distance=..1.4] run function moteur:frapper {degats:1.9,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.stone.hit hostile @a[distance=..48] ~ ~ ~ 1 0.8
particle minecraft:block{block_state:"minecraft:packed_mud"} ^ ^.2 ^1.4 .3 .1 .3 0.1 8 normal @a[distance=..64]
