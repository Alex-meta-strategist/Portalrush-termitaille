# Droit sur sa proie, si rien ne bouche le passage.
execute positioned ^ ^ ^.8 run function termitaille:monstres/pangolosse/pouvoir/sonder
execute if score #n termitaille.monstres.var matches 1.. run return 0
rotate @s ~ 0
execute store result score @s termitaille.monstres.cap run data get entity @s Rotation[0]
