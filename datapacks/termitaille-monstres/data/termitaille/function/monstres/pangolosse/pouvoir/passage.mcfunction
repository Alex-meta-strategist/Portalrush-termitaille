# Ce qui se trouve sur son chemin.
tag @s add moteur.frappeur
execute as @a[tag=moteur.proie,distance=..2.3] unless score @s termitaille.monstres.touche > #t moteur.var run function termitaille:monstres/pangolosse/pouvoir/renverser
tag @s remove moteur.frappeur
# il ne fait pas attention aux termites
execute as @e[type=minecraft:husk,tag=termitaille.monstres.piochon,distance=..2.2] at @s run function termitaille:monstres/pangolosse/pouvoir/aplatir
execute if score #q moteur.var matches 0 run playsound minecraft:block.grindstone.use hostile @a[distance=..48] ~ ~ ~ 1.4 0.5
execute if score #q moteur.var matches 0..1 run particle minecraft:block{block_state:"minecraft:sandstone"} ~ ~.1 ~ .7 .05 .7 0.1 8 normal @a[distance=..64]
