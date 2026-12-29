data merge entity @s {NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:6,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
effect give @a[distance=..2.4,gamemode=!spectator] minecraft:slowness 2 2 true
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 1.3 0.6
particle minecraft:block{block_state:"minecraft:packed_mud"} ~ ~.1 ~ 1.2 .1 1.2 0.2 60 normal @a[distance=..64]
