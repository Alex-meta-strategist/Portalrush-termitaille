# Mèchecourte. Quitte son corps invisible et joue l'animation de mort.
scoreboard players set @s moteur.mort 1
scoreboard players set @s moteur.action 1
scoreboard players set @s moteur.dort 0
scoreboard players set @s moteur.rentre 0
tag @s remove moteur.sommeil
function #moteur:mort
execute on vehicle at @s positioned ~ ~2.324 ~ on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/detacher
ride @s dismount
execute if score @s moteur.rouge matches 1 run function moteur:monstre/palir
playsound minecraft:entity.pillager.death hostile @a[distance=..48] ~ ~ ~ 1.1 0.8
function termitaille:monstres/mechecourte/anim/death
