execute unless function termitaille:monstres/pangolosse/pouvoir/vivant run return 0
scoreboard players add @s termitaille.monstres.temps 1
execute if score #q moteur.var matches 0 rotated ~ 0 run particle minecraft:wax_on ~ ~2.9 ~ .7 .15 .7 0 2 normal @a[distance=..64]
# quatre secondes et demie, puis il se remet sur ses pattes
execute if score @s termitaille.monstres.temps matches 90 on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s affinites.armure 32
execute if score @s termitaille.monstres.temps matches 90 on passengers if entity @s[tag=moteur.racine] run function termitaille:monstres/pangolosse/anim/relever
execute if score @s termitaille.monstres.temps matches 110.. run function termitaille:monstres/pangolosse/pouvoir/reprendre
