# Enclumouche. Quitte son corps invisible et joue l'animation de mort.
scoreboard players set @s moteur.mort 1
scoreboard players set @s moteur.action 1
scoreboard players set @s moteur.dort 0
scoreboard players set @s moteur.rentre 0
tag @s remove moteur.sommeil
function #moteur:mort
execute on vehicle at @s positioned ~ ~1.923 ~ on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/detacher
ride @s dismount
execute if score @s moteur.rouge matches 1 run function moteur:monstre/palir
playsound minecraft:entity.bee.death hostile @a[distance=..48] ~ ~ ~ 1.3 0.4
function termitaille:monstres/enclumouche/anim/death
