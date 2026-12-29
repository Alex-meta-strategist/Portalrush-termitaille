execute as @a[tag=moteur.proie,distance=..3.2] run function moteur:frapper {degats:5,magie:50,element:"sculk",par:""}
# les termites non plus n'aiment pas ça : attirer la TNT sur eux est une bonne idée
execute as @e[type=minecraft:husk,tag=termitaille.monstres.piochon,distance=..3.2] run damage @s 16 minecraft:explosion
particle minecraft:explosion ~ ~.6 ~ .9 .4 .9 0 5 force @a[distance=..64]
particle minecraft:block{block_state:"minecraft:sandstone"} ~ ~.3 ~ 1.2 .3 1.2 0.2 50 normal @a[distance=..64]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1.4 1.1
kill @s
