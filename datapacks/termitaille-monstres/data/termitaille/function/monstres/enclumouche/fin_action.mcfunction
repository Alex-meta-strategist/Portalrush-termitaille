# Enclumouche. Fin d'une attaque : le monstre peut de nouveau bouger.
scoreboard players set @s moteur.action 0
execute on vehicle run attribute @s minecraft:movement_speed modifier remove moteur:fige
scoreboard players set @s moteur.anim -1
function termitaille:monstres/enclumouche/marcher
